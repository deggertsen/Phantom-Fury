# Playtest Log

One entry per headset session. Keep it short; the point is that the verdicts survive the session. Numbers tuned afterwards go in the commit message, with a link back to the entry.

## Template

```
### YYYY-MM-DD — <tester or "self">, <headset>, <build or commit>
Operations played:
Felt good:
Felt wrong:
Confusions (things the tester asked or got wrong without being told):
Comfort (nausea, strain, boundary):
Run log (tools/pull_run_log.ps1): missions and tiers flagged under or over their card
Numbers to try:
```

Every finished round is in the headset's run log. Pull it after the session and paste the flagged rows into the entry; [Difficulty_Tuning.md](Difficulty_Tuning.md) says how to turn them into card and tier changes.

## Standing verdicts (sessions before 2026-10-08, unrecorded)

Developer sessions on Quest 3 across the September and October builds. No per-session notes exist; these are the conclusions that drove the roadmap.

- Combat feels fun. Punch timing, lure placement, block and dodge read well.
- A full run of all six operations takes about 20 minutes.
- The campaign reads as a tutorial. Nothing invites a second run.
- No narrative hook. Chen's lines are flavor; nothing is at stake beyond the current rift.
- The strike-window rule (hits count once the phantom is in reach) has not felt like a problem to the developer. Still to be checked with testers who have not been told the rule.
- Results pointer selection after defeat was unreliable before the 2026-10-03 and 2026-10-04 fixes. Not yet retested.

## Sessions

### 2026-10-09 — self, Quest 3, debug build with the SquatDetector overlay (ef96a58, then eec4d01)

Exercise exploration tests 1 to 3 (`Exercise_Mechanics_Exploration.md`, section 3), read from `SQUAT` logcat lines.

- **Calibration (test 1):** standing eye height read 1.66 m, settling to 1.62 to 1.64 m. No head-height jump on recenter. Measured floor-to-eye height not yet taken.
- **Squats (test 2), detector as built (20 % depth, -50° pitch, 1.0 travel per drop):** 20 of 20 squats counted (drops of 73 to 86 cm, travel per drop 0.04 to 0.15, eyes never below -5°). **13 of 17 waist bends counted**: a bend crosses the squat line with the eyes level, looks down only afterwards, and moves the head almost straight down (travel per drop under 0.3). 2 of 9 side-step ducks counted (travel per drop 0.82 to 2.44). 0 of 6 shallow ducks (deepest 20 %).
- **Fix (eec4d01):** a dip is judged again over the whole dip; pitch limit -30°, travel per drop 0.5, squat depth 25 %. Against the recorded numbers that counts 20 of 20 squats and none of the bends, side ducks, or shallow ducks. **Not yet re-checked on the headset.**
- **Jump signal (test 3):** 10 jumps peaked at 1.89 to 2.15 m/s upward, head 21 to 31 cm above standing, 0.39 to 0.50 s up. 10 calf raises peaked at 0.30 to 0.54 m/s, 4 to 10 cm. Separation about 1.35 m/s against the 0.3 m/s needed: jump detection from head tracking alone is viable. Suggested rule: peak upward speed of 1.0 m/s or more.
- **Performance:** the tutorial Maw's close dropped to 20 fps as the glimpse tentacle first drew (shader compiled on the spot). Fixed in eec4d01 by prewarming the boss and hazard shaders; not yet re-checked.
- **Launch notes:** launching over adb with the headset off shows Meta's "controllers required" dialog until the controllers are picked up. Debug missions launch without a keyboard through the intent extra, e.g. `adb shell am start -n com.phantomfury.resonancerising/com.godot.game.GodotAppLauncher --esa command_line_params --mission=sweep_drill` (the extra name is in the Godot Android library; untried).

**Still to run:** the re-check of bends, side ducks, and squats on eec4d01; the measured eye height; the Sweep Drill (Step 4); the boss Maw with `--mission=the_maw_boss,--maw-breaks`; the glimpse at 90 fps. Hand tracking tests 7 and 8 ran on 2026-10-14 and 2026-10-17 (entry below). For the overlay and `SQUAT` lines, set `debug_enabled` on the Player's SquatDetector before building; it is off in the committed scene.

### 2026-10-11 — self, Quest 3, debug builds eec4d01 through 82a5fee

Squat re-checks, the Sweep Drill, and three runs of the boss Maw, read from `SQUAT` and `PUSHUP` logcat lines. Launch arguments now go in `user://debug_args.txt` (see `GameFlowController._debug_args_file`).

- **Squats and bends:** on eec4d01, 5 of 5 squats counted and 2 of 5 waist bends slipped through with the eyes only 18 to 29 degrees down. David then bowed while looking up at an opponent, which pitch cannot see. The early-arc check (head travel from where the descent began, over the fall, once 8 % of standing height down) measured bows at 0.81 to 1.01 and calm squats at 0.16 to 0.20. Under a live sweep squats leaned more (0.29 to 0.50) and one was called a bow, so the limit sits at 0.75: David would rather let a sloppy bow through than reject a real squat.
- **Sweep Drill:** 4 of 4 sweeps cleared, flawless. "Very cool"; it will be better with a tentacle than a bar. The first sweep dropped to 66 fps generating its sounds; they are built during the menu now.
- **Boss Maw, run 1:** "epic". Sweeps too slow (2.3 to 3.5 s from tell to pass, time to squat and wait), volleys from overhead, slams unreadable, the turn "ok, not amazing", no voice for Chen's boss lines (captions only), pacing slow, push-ups not counted. The bow check also called nearly every boss squat a bow: it measured from where the player last stood fully tall, which side-steps and a ready stance made stale.
- **Run 2:** sweeps "perfect" at 1.6 to 1.7 s. Volleys still high (the escort band was measured from the rift, whose base floats 2.2 m up, and the tear lifted the mouth). The ring-shaped light wall did not read. Rumble in the turn did not help much; the phantoms suddenly reversing is the most dramatic beat. Push-ups counted only with the face down; looking forward held it on the 30 degree line.
- **Run 3:** tentacle now drawn in front of the rift (the portal shader ignored depth), but its root does not sit in the mouth, so it seems to come out of nothing. Push-ups looking forward counted: 10 clean reps in a window (head travel 22 to 38 cm, face 16 to 28 degrees down); entering and leaving the plank added 8 to 9 cm wobbles, now below the 12 cm rep line.
- **Still open:** the tentacle's root in the mouth; the slam lane and curtain and the lower escort band not yet judged in a run; ideas for the turn (brainstorm in progress, no changes yet); Chen's voice lines (the ElevenLabs key on this machine is rejected as invalid); the feint (hold a sweep while the player is already crouched) is proposed, not agreed; hand tracking tests 7 and 8 (run since, entry below).

### 2026-10-11 (evening) and 2026-10-13 — self, Quest 3, debug builds 4935549 and 1e2cb39

- **Entrance run (4935549):** the eye looked "odd rather than scary" and was removed. The tentacles prying the Maw open landed; David asked for them to hold the rim through the fight, which 1e2cb39 does. The narrower (0.7 m), faster slam "feels right". Chen's voice lines played for the first time.
- **Verdict:** "the boss fight is pretty solid at this point"; the missing piece was jumping, built in 1e2cb39 (a jump pair of low sweeps per cycle). **The jump build has not been played on the headset yet** (the Quest was not connected when it finished).

### 2026-10-14 and 2026-10-17 — self, Quest 3, handtest builds d8455cf and d2fb982
Tests 7 and 8 (hand tracking build, `tools/build_quest_debug.ps1 -HandTrackingTest`), room lit, read from `HANDTEST` logcat lines (the overlay header was not visible to David, so nothing was read off it). Raw logs in the session notes folder (`handtest_2026-10-14`).
Test 7, simultaneous off, frequency high (Fast Motion Mode), controllers put down:
  Right: jabs counted 7/7, hooks 6/7 (1 dropped), uppercuts 6/6 with 3 dropped; dropped 4; drops 4; jumps 12
  Left:  jabs counted 5/7, hooks 5/7 (2 dropped), uppercuts 4 dropped (10 punch events, several made by pose jumps); dropped 6, missed about 4; jumps 16
  Typical peak speed per punch type (rep / calc): jabs 3.3 to 7.9 m/s right, 7 to 10 left. Hooks and uppercuts have no clean reading: pose jumps of 25 to 99 m/s and impossible 12 to 24 m/s frames. `rep` always equals `calc`: the runtime's palm velocity is not an independent reading, and on the frame a hand is picked up it reports 50 to 135 m/s (now filtered as a jump, d2fb982).
  Controller baseline jab speed: 5.4 to 8.2 m/s (5 jabs)
  FIST held through punches (always / mostly / no): always on jabs (curl 0.76 to 1.00). Held fists 0.97 to 1.00, open hands 0.08 to 0.14; 5 fast open-hand swipes reached 5.7 to 12 m/s at curl 0.07 to 0.08.
  Palm sphere lag by eye (none / visible / bad): visible to bad. "There is definitely enough latency that I'm thinking hand tracking alone is a no go."
  Where tracking drops (no speed limit found: jabs at 7.9 m/s and swipes at 12 m/s held): uppercuts finishing close under the headset; the wind-up of a wide hook outside the cameras (11 drops per hand in about 6 wide hooks, 13 jumps on re-acquiring); fists up at the face in a cover block (about 32 drops per hand in 19 s, flickering twice a second). Forearms crossed at the chest held (1 drop in 7 s); wrists crossed in front of the face held (3 brief drops in 7 s).
  Verdict: dropped + missed per 20: right 4, left 6 to 10. Fails the bar of 2. Hand tracking cannot be required for combat.
Test 8:
  simultaneous: supported. Resumes with no error. The runtime starts each launch with it paused.
  Controller on strap -> optical hand, no menu (yes / no, how long): yes. One hand 0.43 s after resuming; both hands within about a second.
  Grip again -> controller (yes / no, how long): yes, at once (both hands within 0.2 s), no gap.
  Palms on floor, controllers hanging, 10 s: 0 drops, conf HIGH, 26/26 joints through the hold and 3 slow push-ups; curl 0.08 to 0.13.
  Without simultaneous, controller on strap: that hand goes to NONE (no tracked hand) while the other hand holds its controller.
  Double jabs with one hand optical and one on a controller: the optical hand dropped nothing in 14 punch events.
  Verdict: the fallback exists. Fight on controllers, let them hang for the floor, hands tracked, no menu.
Odd readings or crashes: no crashes. Pinch does not select menu items (the menus listen to the controller trigger only). A controller put down on a table still reports a tracked pose, so the probe shows `BOTH` with the controllers lying down: a controller's pose does not say it is held. The XR Tools glove models follow the controllers, not the tracked hands, which read as "it doesn't see open versus fist". On 2026-10-17 the head read 2.6 m standing (1.58 m on 10-14): the Quest's floor level was about 1 m off, so the push-up detector never saw a plank; re-set the floor in the boundary before the next push-up session.

### 2026-10-17 (afternoon) — self, Quest 3, debug builds c2d93c0 through 19a1fd3
Simultaneous hands and controllers built into the game (decision 39), checked in the menu and in a boss fight, read from `HANDS` and `PUSHUP` logcat lines.
- **Free hands in the menu:** letting a controller hang moved that hand's glove and gauntlet onto the tracked hand within about half a second, a fist powered the gauntlet, the glove's fingers followed, pinch selected a menu button, and gripping again brought everything back. **The first two builds put the gauntlets sideways:** the palm joint's rotation is not the same for a camera-tracked hand and for one the runtime builds around a held controller, and the controller-in-hand pose was being measured as the controller dropped (70 to 90 degrees off). Fixed in 19a1fd3 with a hand frame built from joint positions and a measurement taken only during a still grip; then "it worked this time as expected" in a handshake and palm down.
- **Boss fight (`--mission=the_maw_boss --maw-breaks`), floor re-set first:** two spent tentacles, 10 push-ups counted at each (head travel 23 to 42 cm), no script errors. The hands did not stay free on the floor: in the first set the left hand flipped between free and held about four times in 10 s and both went back to held a second in; in the second set no free hand was logged. Every plank was entered on head height alone (`palms=UNKNOWN`).
- **First boss run:** the hands went back to held on the floor, so the palms rule could not apply (resolved in the second run below).
- **Second boss run (592e9f8), after David's call that gauntlets staying with the controllers is fine "so long as we can track that the gauntlets are on the ground":** a plank now counts a hanging controller near the floor as a hand down. Both planks entered `ON_FLOOR` from the controllers (4 to 13 cm), 10 of 10 push-ups twice, no script errors, "it all felt right". The only refusal was taking the headset off (controllers at 0.71 and 1.16 m). The highest controller reading in a set was 0.24 m, so the cutoff went from 0.25 to 0.30 m.

### 2026-10-17 — self, Quest 3, debug build of the training chamber (d3cd00b)

Training played start to finish once, Chen voiced; about 4 minutes 10 seconds from her first word to sign-off (logcat `CHEN` lines).

- **Felt good:** the developer is happy with where it is. The chamber, the paused holograms, the beat order, and the lines all landed; only timing needs adjusting.
- **Felt wrong:** Chen's instruction came too late to follow. Each line waited for the phantom to fly in and pause, so the recruit could act before hearing it. The log shows it: "Tap this one" came 6 s after the previous line and was followed by "Lighter than that" (the tap landed hard before it was heard), the hard hit was followed by "Harder than that", and "This next one, I'm letting through" was followed by "I said let it in" (the phantom was struck before "hands down" was heard).
- **Fix:** Chen now gives each instruction while the phantom is still flying in (`approach_lines` in `TutorialDirector._send_held`), and the cue to act comes last: the tap and hard-hit instructions, hands down before the possession phantom arrives (it is released once she has said it), green's both-hands line, the yellow and blue hand lines, and the pink lane lines during its tell. **Not yet re-checked on the headset.**
- **Not yet checked:** hold distance against a real jab, the glove check, the punch power band at real speeds.

### 2026-10-24 — self, Quest 3, debug build of merged main (4cdbf27)

Training, a Standard operation for the fly-past fix, and the Full Resonance Maw, on the build that merged the tutorial, difficulty tiers, hand tracking fallback, and the turn-back fix.

- **Felt good:** training "feels good" with Chen's instructions now arriving while the phantom flies in. Phantom behavior is where it should be; the turn-back after a dodge reads right. The boss fight "feels quite good."
- **Felt wrong:** every boss fight runs the same order of attacks. The cycle should be randomized so a second fight does not play like the first.
- **Numbers:** operations finish well under the expected-time ranges on the cards. Not retuning yet; the ranges are still wave-table estimates (Known Issues 6).
- **Next:** the developer wants to get the build in front of a broader group of testers.

### 2026-10-25 — alpha channel build, v1.0.0 code 2, commit a379373

First build uploaded to Meta. Channel alpha, app 1380039785197018, build ID 1381106231757040, APK sha256 ebb6b42a198577c5243eb3b514aedafe1964c4223cbb334b2d22a8ad5ee6f83b (124.1 MB). Notes: first tester build with the Phantom Fury rename, wraparound city map, shuffled boss cycle, dodged phantoms turning back. Target SDK 34 (Meta rejected 36 on the first attempt); the export warned that no build tools match SDK 34 and used 35.0.0, which Meta accepted. Meta's own validation and compatibility tests were still running at upload time.

Testers added to the channel see it under Library, My Preview Apps. Tester reports go in entries below, each naming this build.

### 2026-11-01 — alpha channel build, v1.0.0 code 3, commit 49a49d7

Second alpha build. Channel alpha, app 1380039785197018, build ID 1400759883125008, APK sha256 d31fb2cffa15a1862f32204fdff6892c3e7cfbc4aa48ac10ca7315dcc38b11ee (124.2 MB). Notes: the world map (pick a continent, then a city, then a district; two fronts; cities by state; one generated section per city; operations liberate), seven breach-site environments chosen by district, districts that run as long as operations, mission names with no boss called out, results that work as the city map, and the punch direction fix after a Meta recenter (PRs #12 through #16). Meta's validation and compatibility tests were still running at upload time. The upload utility reported that a newer version of itself (211.0.0) is available; not updated yet.

Things to feel on this build, from the developer's 2026-10-26 debug-build playthrough: zoom pacing on Quest, whether city targets are big enough at region zoom, hold-the-line length at Standard, and the fling direction after a recenter.

### 2026-11-02 — alpha channel build, v1.0.0 code 4, commit 67cbbbc

Third alpha build. Channel alpha, app 1380039785197018, build ID 1402011769666486, APK sha256 444162b6ed6febc709fa99390b13acc3f035786213505775ecc0f8a51dc83132 (124.2 MB). Notes: the world map is the front door (training, then straight into the war; Breach Night gone from the menus), fronts recede as cities are liberated and never advance, Reset to First Launch in Settings, one region per continent with Oceania spanning Indonesia to Hong Kong, Full Resonance as a pace tier (a phantom every second or two, two more live, health scaled per rift group so missions stay about a tenth longer), session stats and medals on results (PRs #17 through #21). Meta's validation and compatibility tests were still running at upload time. The upload utility again reported version 211.0.0 of itself available; not updated.

Things to feel on this build: the first boot after a reset (world map with Training leading), an overrun district at Full Resonance (is the feed readable at five live phantoms, do missions still run 3 to 5 minutes), the Asia and Oceania outlines, and liberating a city to see its front recede. Pull `user://run_log.csv` with `tools/pull_run_log.ps1` after tester sessions.

### 2026-11-07 — self, Quest 3, alpha build code 4 (67cbbbc)

- **Difficulty.** The tiers still do not feel distinct. A full pass on every mission kind at every tier starts with a layout of what each one is today ([Difficulty_Matrix.md](Difficulty_Matrix.md)), then adjustments agreed from it.
- **Chen's first-attempt line.** "We haven't seen this rift before" played at the start of almost every mission: every world district is a new mission id, so the first-attempt moment fires nearly every time. Ten more first-attempt lines added and voiced; all fourteen pass `check_vo.ps1`.
- **Pink floor lane removed.** Too strong a tell, and the pink was already easy to dodge. The bill and the straightening aim are the tell now. Training's card and Chen's pink lines no longer mention a lane.

### 2026-11-08 — alpha channel build, v1.0.0 code 5, commit a0d9361

Fourth alpha build. Channel alpha, app 1380039785197018, build ID 1416425178225145, APK sha256 12a247234a6e3a190f86e695529fddcddf5e30adebb69394ca88eb58d57b6ac9 (131.2 MB). Notes: Easy, Medium, and Hard each have their own missions; new Ray and Eel phantoms for squats and jumps; bigger pinks; the Maw's lighter form closes some Medium sectors; 400+ new Chen lines (PR #22). Meta's validation and compatibility tests were still running at upload time.

Things to feel on this build: Hard (Flurry, Storm, Undertow, Last Stand, Shut the Maw), the Ray at speed in Low Ceiling and on Hard, and the Eel on the floor in time to jump. Easy, Medium, the doubled pinks, and the lighter Maw already felt good on the development build. Pull `user://run_log.csv` with `tools/pull_run_log.ps1` after tester sessions.

### 2026-11-08 — design session (no headset), after alpha build code 4

Not a play session: David's answers to the difficulty layout ([Difficulty_Matrix.md](Difficulty_Matrix.md)), and what was built from them.

- **Decided.** A step up is more phantoms, a bit faster, and new body movements; forgiveness stays. Easy is clearly gentler and intensity rises at every level whatever the mission; harder levels may run longer. Each level gets its own missions, with a finale closing each section. Yellow and blue stay the most frequent, green the least, and pinks come more on Medium and Hard as an extra layer between punches. Movement comes from new phantoms, the Ray and the Eel, not the rift; push-ups stay with the tentacles (the Flatfish was rejected). Every Hard mission asks for squats and jumps, to try. Names agreed: Clean Seal, Cover the Team, First Charge; Flurry, Crossfire, Low Ceiling, Close the Sector; Flurry, Storm, Undertow, Last Stand, Shut the Maw. Per-district twists are on hold until the missions are balanced.
- **Built.** The three levels' missions, the Ray and the Eel, the extras layer, Last Stand's three doors across the front, and the Maw's lighter form for Medium's finale. Chen's script tripled to 622 voiced lines before the ElevenLabs subscription ended.
- **No slams at Medium.** After reading the build, David cut the lighter Maw's slam that pulled straight back: slams belong to Hard and always end in push-ups, so any other slam would confuse. The lighter form now sweeps at duck depth and throws its volley. Its withdraw line and one countdown take that said "Mind the slams" were removed (618 voiced lines).
- **To feel on the next build.** Whether Easy, Medium, and Hard now feel clearly apart; the Ray's readability at speed; the Eel on the floor in time to jump; Storm and Last Stand intensity; and the lighter Maw.

### 2026-11-08 — headset session, Easy and Medium (development build)

- **Feel.** Easy and Medium feel a lot better: the levels read as distinct now. No Rays or Eels seen yet (none at Easy by design; Medium's Rays are in Low Ceiling and Close the Sector), so no feedback on them.
- **Close the Sector's boss felt pretty good.** Asked for its jump pair back so it is more than ducks and the escort, and for a bigger escort. Done: the lighter Maw keeps its low-sweep jump pair (still no slam), and a summon calls six phantoms instead of four, on both forms so Hard never has less.
- **Pinks doubled.** Body and contact radius both twice the size (contact 0.6 m from its path instead of 0.3), so getting out of the way takes a real step. Training's clearance before it releases a paused pink rose from 0.5 m to 0.75 m to stay outside the new radius.

### 2026-11-08 — alpha channel build, v1.0.0 code 6, commit 8bfab15

Fifth alpha build. Channel alpha, app 1380039785197018, build ID 1416704661530530, APK sha256 f1ef3a26b6a921848ed488facca734db6ba4d49bb6935b4eb53c4c053666c61c (131.2 MB). Notes: Chen's phantom warnings now track incoming threats; text labels removed from rifts and turn chevrons (PRs #24, #25). Meta's validation and compatibility tests were still running at upload time.

Things to feel on this build: whether Chen's warnings land in time for the phantom they name, and whether rifts and turns still read clearly without their labels.

### 2027-01-01 — alpha channel build, v1.0.0 code 7, commit bb473a2

Sixth alpha build. Channel alpha, app 1380039785197018, build ID 1531924726675189, APK sha256 6b1ccf8692db332f334405731e6fbc5a830993bbc7bbe3254a2dace19463ff60 (131.2 MB). Notes: the pillars that stood between the player and the rifts are gone from every site (PR #26). Meta's validation and compatibility tests were still running at upload time.

Things to feel on this build: whether the view to the rifts is clear at every bearing, and whether the open pad still feels anchored with only the dashed floor ring marking its edge. The removal was checked on desktop only before this build.
