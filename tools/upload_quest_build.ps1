# Uploads a Quest build to a Meta release channel with ovr-platform-util.
#
#   powershell -File tools/upload_quest_build.ps1 -Channel alpha -Notes "First tester build"
#   powershell -File tools/upload_quest_build.ps1 -Channel beta -Apk builds\phantom-fury-release.apk
#
# Credentials come from the ignored export_credentials.cfg next to the keystore settings:
#   meta/app_id="1234567890"
#   meta/app_secret="..."        (App Credentials from the dashboard's Development > API page)
# or, instead of the secret, a user token:
#   meta/token="..."
# Environment variables META_APP_ID, META_APP_SECRET, and META_TOKEN override the file.
# Nothing here is ever written into the project or printed.
#
# The utility is looked for on PATH, then at %APPDATA%\PhantomFray\ovr-platform-util.exe.
# Download it from the Meta developer site (Distribute > Platform Command Line Utility).
#
# After the upload the script waits for Meta's malware and security checks. Exit codes:
#   0    uploaded, and the checks passed
#   1    not uploaded
#   2    uploaded, but the checks failed or the wait broke off: see the dashboard
#   124  uploaded, but the checks gave no verdict, mostly from outlasting -CheckTimeoutSeconds
# Waiting needs utility version 211 or later (`ovr-platform-util self-update`).
param(
    [Parameter(Mandatory = $true)] [string] $Channel,
    [string] $Apk,
    [string] $Notes = '',
    [ValidateSet('TEENS_AND_ADULTS', 'MIXED_AGES', 'CHILDREN')] [string] $AgeGroup = 'TEENS_AND_ADULTS',
    [ValidateRange(1, 86400)] [int] $CheckTimeoutSeconds = 1800
)
$ErrorActionPreference = 'Stop'

$projectRoot = Split-Path -Parent $PSScriptRoot
if (-not $Apk) { $Apk = Join-Path $projectRoot 'builds\phantom-fury-release.apk' }
if (-not (Test-Path $Apk)) { throw "No APK at $Apk. Build one with tools\build_quest_release.ps1 first." }

$credentialsPath = Join-Path $projectRoot 'export_credentials.cfg'
$credentials = @()
if (Test-Path $credentialsPath) { $credentials = Get-Content $credentialsPath }
function Read-CredentialValue([string] $key) {
    $line = $credentials | Where-Object { $_ -like "$key=*" } | Select-Object -First 1
    if (-not $line) { return $null }
    return ($line.Split('=', 2)[1]).Trim('"')
}
$appId = if ($env:META_APP_ID) { $env:META_APP_ID } else { Read-CredentialValue 'meta/app_id' }
$appSecret = if ($env:META_APP_SECRET) { $env:META_APP_SECRET } else { Read-CredentialValue 'meta/app_secret' }
$token = if ($env:META_TOKEN) { $env:META_TOKEN } else { Read-CredentialValue 'meta/token' }
if (-not $appId) { throw 'No Meta App ID. Put meta/app_id="..." in export_credentials.cfg or set META_APP_ID.' }
if (-not $appSecret -and -not $token) { throw 'No Meta App Secret or token. Put meta/app_secret="..." (or meta/token="...") in export_credentials.cfg, or set META_APP_SECRET / META_TOKEN.' }

$util = Get-Command ovr-platform-util -ErrorAction SilentlyContinue
if ($util) { $utilPath = $util.Source } else { $utilPath = Join-Path $env:APPDATA 'PhantomFray\ovr-platform-util.exe' }
if (-not (Test-Path $utilPath)) {
    throw "ovr-platform-util not found on PATH or at $utilPath. Download it from https://developers.meta.com/horizon/resources/publish-reference-platform-command-line-utility/ and put it there."
}

# Older utilities ignore the wait option without a word, which would read as the checks passing.
$version = [regex]::Match(((& $utilPath version) -join "`n"), '(\d+)\.\d+\.\d+').Groups[1].Value
if (-not $version -or [int]$version -lt 211) {
    throw "ovr-platform-util at $utilPath is version '$version'; waiting for Meta's checks needs 211 or later. Run: & '$utilPath' self-update"
}

$arguments = @('upload-quest-build', '--age-group', $AgeGroup, '--app-id', $appId, '--apk', $Apk, '--channel', $Channel,
    '--wait-for-postprocessing', '--postprocessing-timeout-seconds', $CheckTimeoutSeconds)
if ($token) { $arguments += @('--token', $token) } else { $arguments += @('--app-secret', $appSecret) }
if ($Notes) { $arguments += @('--notes', $Notes) }

Write-Host "Uploading $(Split-Path -Leaf $Apk) to channel '$Channel' as app $appId ($AgeGroup)"
& $utilPath @arguments | Tee-Object -Variable output
$code = $LASTEXITCODE
# The utility also exits non-zero when the upload worked and the checks did not. It prints the
# build ID once the build is up, which tells the two apart.
$text = $output -join "`n"
$build = [regex]::Match($text, 'Created Build ID: (\d+)').Groups[1].Value
if ($code -ne 0 -and -not $build) { throw "Upload failed with exit code $code" }
# An end state the utility does not know exits 0 with only a warning, so look for the pass itself.
if ($code -ne 0 -or $text -notmatch 'Postprocessing checks passed') {
    $results = "https://developer.oculus.com/manage/applications/$appId/builds/$build/test-results/"
    if ($code -in 0, 124) {
        Write-Warning "Build $build is uploaded, but Meta's checks gave no verdict (waited up to $CheckTimeoutSeconds seconds). See $results"
        exit 124
    }
    Write-Warning "Build $build is uploaded, but Meta's checks did not pass (exit code $code). See $results"
    exit 2
}
Write-Host "Uploaded, and Meta's checks passed. Add testers to the '$Channel' channel in the developer dashboard if they are not on it yet."
