# Update evaluation: modules/mod-dungeon-clear

- Upstream: https://github.com/jrad7/mod-dungeon-clear.git
- Pinned (running on ashenvale): `0ed117bb67148091b37541e19c1ae8e19a5260d3` (2026-08-19T08:14:58-05:00)
- Candidate (HEAD): `dc447a0f3f3807f498e00cf714b1d455f133b8ee` (2026-11-22T14:16:36-06:00)
- Generated: 2026-11-27T10:19:01Z by scripts/evaluate-update.sh

## Commits between pin and candidate

Count: 197

```
dc447a0 2026-11-22 Merge pull request #66 from Vezajin/feat/dc-leader-election
142732c 2026-11-14 fix(engage): drop an engage-trash sticky the corridor band has left
1f683e8 2026-11-14 fix(karazhan): follow AC #28315's DBC-ordered boss ids
456fb8e 2026-11-09 docs: name the dead and non-tank cases where the main tank is not a candidate
bb89e48 2026-11-09 Merge branch 'master' into feat/dc-leader-election
93f1a6e 2026-11-09 refactor: the leader is always playerbots' main tank, drop DungeonClear.LeaderElection
484c802 2026-11-07 fix(ci): patch upstream core's missing <utility> before the gtest build
34db0aa 2026-11-07 fix(testdeck): green the testdeck CI on Starlette 1.10 and ubuntu 26.04
fa1c262 2026-11-07 feat(testdeck): show loot so far on the Live run card
dc7c09a 2026-11-07 feat(testrun): log rare-or-better loot in the run record
0484801 2026-11-07 fix(loot): hold the run end until the last boss is looted
0dfe558 2026-11-04 Merge pull request #65 from Vezajin/fix/dc-leader-run-owner
7ba97e9 2026-11-03 docs: LeaderElection registry and conf text match where mode 1 differs
da95604 2026-11-03 fix: LeaderElection reads anything but 1 as 0, and says where mode 1 differs
4c1aaa3 2026-11-03 feat: DungeonClear.LeaderElection picks the tank that leads
709b893 2026-11-03 fix: clear the wing latch on the old owner when dc on moves the run
9bdca3e 2026-11-03 fix: carry the wing latch over when dc on moves the run
e9efdfa 2026-11-03 fix: keep one run per group, and say so in the election comments
734c340 2026-11-03 fix: the tank that holds the run keeps the lead
6f81199 2026-11-02 tune(raid-mc): clear Baron Geddon before Shazzrah
db160a9 2026-10-31 Merge pull request #63 from MrGuato/feat/raids-arlokk-ouro-bwl-fixes
4599ce1 2026-10-27 fix(pull): keep forcing a pull-back boss whose pull fizzles
36c9958 2026-10-27 fix(pull): let a forced boss keep the path its engage starts
5ccae94 2026-10-27 fix(testrun): gear the Onyxia test row as WotLK
a8a1cca 2026-10-27 fix(raids): force Jeklik off her ledge in Zul'Gurub
9c563b3 2026-10-27 fix(panel): a skipped boss also closes the repeatable event before it
8547f4c 2026-10-27 fix(raids): keep the tank off Ouro's mound while he is submerged
66a1849 2026-10-27 fix(raids): pull the trash around the Gong of Bethekk before ringing it
2dcc4f2 2026-10-27 fix(status): only name an event that Drive is still running
c1a08c1 2026-10-27 build: compile t/TestClassicRaids.cpp and note the new raid sources
e683923 2026-10-27 style(raids): int32 boss-state slots, as Molten Core declares them
118d117 2026-10-27 feat(testrun): add ZG, AQ20, AQ40 and Onyxia to .dc test
d504fce 2026-10-27 feat(raids): add Arlokk (Zul'Gurub) and Ouro (Ahn'Qiraj) to the clear
e05d21b 2026-10-27 feat(status): report scripted events, swimming and route planning
c5a0a5a 2026-10-27 fix(panel): repeatable events no longer read Alive for the whole run
98c7deb 2026-10-27 fix: raid muster and wipe chat lines showed a garbled dash
7fb6ebd 2026-10-26 fix(roster): find ICC / Ruby Sanctum bosses on heroic difficulty
f5ff9b5 2026-10-26 fix(assist): stop the leader-assist / advance 5yd ping-pong; Aran's Blizzard is no holder
ce4bcba 2026-10-26 fix(rez): never stand the run down over the leader's own corpse
fbe0797 2026-10-26 fix(kara): rescue a party carried down under the Guardian's Library
1933571 2026-10-26 fix(strat): rescue a party that drops through the Scarlet trap-alley hole
606a38c 2026-10-26 feat(bfd): Blackfathom Deeps - the jump puzzle, the Sarevess passage, the Fires of Aku'mai
62d4caa 2026-10-26 feat(events): party-wide off-mesh chains (RawPath, fall volumes) and water breathing
e2d5949 2026-10-26 feat(roster): pooled-spawn bosses re-anchor on the spawn the live creature stands at
fcb680f 2026-10-22 Merge pull request #61 from alexanderschwarzkopf8/fix/testrun-avoid-aoe-after-grouping-v2
52d9408 2026-10-22 fix(testrun): rebuild member strategies after grouping so every member gets avoid aoe
27048f6 2026-10-21 Merge pull request #58 from alexanderschwarzkopf8/fix/lab-dclab-unit-v2
43e27c6 2026-10-21 Merge pull request #57 from alexanderschwarzkopf8/fix/stratholme-fallen-critters-6yd-v2
b056720 2026-10-21 Merge pull request #56 from alexanderschwarzkopf8/fix/testrun-timeline-boss-bit-v2
7f63c22 2026-10-21 Merge pull request #55 from alexanderschwarzkopf8/fix/rez-recognise-custom-class-resurrects-v2
b2b5b6c 2026-10-20 feat(ubrs): The Beast on a camp south of his evade line, Drakkisath's room pre-clear
104a382 2026-10-20 feat(ubrs): Blackrock Stadium event - muster, start, hold through Rend and Gyth
4dde85f 2026-10-20 feat(ubrs): cross the Rookery on an authored lane, clear of the egg traps
093486a 2026-10-20 feat(ubrs): Blackrock Altar event - muster, ritual, incarcerators, Emberseer's release
7960d49 2026-10-20 feat(ubrs): Dragonspine Door and Dragonspire Hall events
20ad408 2026-10-20 fix(lab): spell out DcLab::Unit in DcLabOracles.cpp
dbeaadf 2026-10-20 fix(stratholme): despawn fallen trap critters after 6yd, not 20
ea47756 2026-10-20 fix(testrun): credit a mask kill to the boss, not an objective sharing its bit
2ff4037 2026-10-20 fix(rez): recognise classes that know a resurrect of their own
1f06e65 2026-10-20 fix(rez): reset the NoRezzer clocks when everyone is back up
5c858d6 2026-10-19 fix(stall): no false stalls from the stalled fallback or the arbiter
ec3108f 2026-10-19 fix(assist, engage-trash): give up a target no route or walk-in can reach
0e1d583 2026-10-19 fix(brd): Emperor's throne room - pre-clear it in order and never wake him early
10c5db9 2026-10-19 feat(brd): Iron Hall - fight around the Ironhand Guardians' fire
5195d67 2026-10-19 feat(brd): Lyceum braziers - hunt Flame Keepers, carry the torches, move as one
409849b 2026-10-19 feat(brd): Tomb of the Seven - muster, Doom'rel's challenge, self-restart on reset
ec693d0 2026-10-19 feat(brd): Grim Guzzler events - Hurley's kegs, Ribbly's challenge, Rocknot's ale run
495fd6f 2026-10-19 fix(nav): a dais boss with no stock route is judged by sight, not as a floor away
a712753 2026-10-19 fix(combat): unseen attackers no longer keep the phantom-combat hatch shut
0dde13d 2026-10-19 fix(loot): always loot encounter chests
6a675c3 2026-10-19 fix(maraudon): clear the dungeon-finder wing the group queued for
e6524b1 2026-10-19 fix(queuefill): keep the filled party until the player leaves the group
3815547 2026-10-16 Merge PR #40: fix(deadmines) anchor Sneed on Sneed's Shredder
75c1c05 2026-10-16 fix(deadmines): anchor Sneed on Sneed's Shredder so he is in the roster (#40)
da0bdfb 2026-10-12 fix(gate): apply food/worldbuff on dungeon entry only, never strip worldbuff
07f8e33 2026-10-11 feat(tools): dungeon_model.py --no-rings draws just the spawn layout
39e9603 2026-10-11 feat(tools): gen_navmap.py renders a map's navmesh to a world-aligned PNG
cd74fa3 2026-10-10 feat(testdeck): opt-in iframe embedding via allowed_frame_ancestors
a139da2 2026-10-10 fix(build): name exclusion pools under both enumerator spellings
587b8ff 2026-10-10 fix(gate): install the food strategy on any in-dungeon bot missing it
d224254 2026-10-07 fix(build): read PlayerbotAIConfig under both member spellings
3970a30 2026-10-07 fix(bm): split the P4 -> P2 portal-grounds hop through the ford
d290510 2026-10-07 fix(st): stop acting on state built for a previous objective
ec06692 2026-10-07 fix(strat): break the three Stratholme deadlocks from sk-20261003-174711
be8f9d0 2026-10-07 fix(pull): tank joins a party fight he is only combat-flagged for
8d5181a 2026-10-07 fix(pull): passive reaper no longer strips the scout-aggro hold
9a9446d 2026-10-07 fix(pull): DPS hold every damage action for the tank's threat lead
0b6dd16 2026-10-07 feat(lab): Pull Lab - trace recorder, oracles, runner, regression museum
60f3d98 2026-10-01 feat(nav): support mod-playerbots #2747 movement
b501c63 2026-09-28 feat(brd): split Blackrock Depths into Detention Block and Upper City
52d0690 2026-09-28 feat(testdeck): resolve retired dungeon tokens through catalogue aliases
d3b06b8 2026-09-28 feat(brs): split Blackrock Spire into LBRS and UBRS wings
bbf3442 2026-09-28 fix(testdeck): create soak lock lazily for Python 3.9
e1fb06d 2026-09-28 feat(bgqueuefill): battleground instant queue fill
0b9e51b 2026-09-28 refactor(queuefill): lift shared pool-bot helpers into Util/DcPoolBots
82e5854 2026-09-28 feat(testrun): raise default levels for RFC, WC, Deadmines, SFK
b042385 2026-09-28 feat(testdeck): per-dungeon tiles on the Continuous page; fix page overflow
1d2c346 2026-09-28 fix(soak): load long pools in chunks instead of one console line
86e2cca 2026-09-28 fix(testrun): harness bots no longer count against MaxAddedBots
247fef2 2026-09-28 feat(testdeck): Continuous soak mode
19db344 2026-09-28 perf(tools): dc_test_run.py seeks by time; sk- session summaries
1fe077c 2026-09-28 feat(testrun): pool + endless plans with edit, pause and checkpoints
fcd1ea9 2026-09-28 Merge branch 'fix/msvc-near-macro'
a4220dd 2026-09-28 fix(msvc): rename `near` local in DcRezRecovery
114d70a 2026-09-28 fix(kara): Moroes room clear takes clean lanes first; anchored camp fights
62dc94a 2026-09-28 fix(approach): stop the tank ping-ponging between two movers
8fa6103 2026-09-28 fix(nav): keep the tank and the party on the right floor in Karazhan
ee6a971 2026-09-28 fix(pull): hold the party on an unplanned aggro and drag it back
3cbb91e 2026-09-28 feat(kara): pre-clear Moroes' Banquet Hall with straight-back lanes
198e9d7 2026-09-28 fix(door): release door-owned stalls; walk-in and GO-LOS read the real door
1843f5c 2026-09-28 feat(kara): play Echo of Medivh's chess game; Prince behind Chess
3ab6376 2026-09-28 feat(kara): roster, doors, sealed rooms, Nightbane and Opera events, routes
9557a8e 2026-09-28 feat(testrun): Karazhan raid row, per-map size caps, scoped scenarios
36e8cdd 2026-09-28 feat(events): any-of spawn waits, boss-state gates, instance-data anchors
805b909 2026-09-25 Merge fix/playerbots-core-alignment
cd92565 2026-09-25 fix(compat): build on the upstream-shaped playerbots core
3fb3566 2026-09-22 Merge fix/boss-index-thread-safe-init
b5ccac1 2026-09-22 fix(data): make BossSpawnIndex and DungeonSpawnGraph init thread-safe
b77502f 2026-09-18 Merge fix/drop-playerbots-db-revision-mock
fbaaf0d 2026-09-18 fix(test): drop the GetPlayerbotsDBRevision mock the core no longer declares
29c53fd 2026-09-13 feat(oculus): implement The Oculus (map 578)
af5fe2f 2026-09-12 fix(nav): route straight on maps the core runs without pathfinding
c5f31b3 2026-09-12 feat(toc): implement Trial of the Champion (map 650)
98929d6 2026-09-10 diag(testrun): record the escortee and the floor under every unit at teardown
1d49044 2026-09-10 feat(cos): implement the Culling of Stratholme (map 595)
c30f084 2026-09-10 fix(events): drill C++-scripted gossip submenus, not just DB ones
c09adcd 2026-09-09 fix(hor): make the escape from the Lich King survivable
e999e95 2026-09-09 fix(events): a drivesInCombat driver went dark in the non-combat engine
fe57123 2026-09-09 fix(hor): nav-ignore the Frostmourne dais, and skip out-of-phase doors
f009d73 2026-09-09 feat(hor): implement Halls of Reflection (map 668)
3dd90f7 2026-09-07 fix(events): latch an anchored driver-hook event as started
b7338bc 2026-09-07 feat(pos): implement Pit of Saron (map 658)
10fc340 2026-09-07 feat(access): grant dungeon attunement before teleport and queue fill
c32a384 2026-09-05 fix(addon): drop the all-in-one BuildChatPacket overload
1ed526b 2026-09-05 feat(testrun): add Gruul's Lair (565) as the first TBC raid row
bd8b33a 2026-09-05 fix(advance): drop two dead symbols in DcAdvanceAction
b0884fd 2026-09-03 tune(dungeonqueuefill): the default concurrent-fill cap is 3, not 2
0e07e06 2026-09-03 fix(tools): the determinism guard no longer fails on its own explanation
eb95a1a 2026-09-03 feat(dungeonqueuefill): fill a Dungeon Finder queue with bots instantly
88d26d0 2026-09-02 refactor(provision): hoist the one-factory-roll-per-tick ration realm-wide
06f7443 2026-09-02 fix(nav): net progress is the only thing that clears the recovery ladder
ee8e990 2026-09-02 fix(combat): a trigger creature is never a legitimate combat holder
3e63286 2026-09-02 feat(utgarde-pinnacle): implement map 575 - roster, routes, harpoon driver
8224099 2026-09-02 fix(advance): off-line rejoin must prove it moved
ef4ce2b 2026-09-02 feat(hol): implement Halls of Lightning events (map 602)
919cf22 2026-09-01 feat: DungeonClear.Enable master switch
e5dcaac 2026-09-01 fix(events): resolve gossip option by position, not raw OptionID
aa1fea1 2026-09-01 feat(hos): implement Halls of Stone events (map 599)
7d91870 2026-09-01 feat(testrun): field death knights in WotLK test comps
5c6650a 2026-08-31 fix(nav): screen the spline's opening leg against the navmesh, not just LOS
f14da71 2026-08-31 fix(stranded): match the stranded rescue to the tank's live advance gate
4853e6f 2026-08-31 fix(loot): stop the loot-roll rung starving the driving ladder
6ec5822 2026-08-31 diag: record when each bot's DC ladder last ran
9833f4c 2026-08-31 feat(failsafes): purge unendable combat and recover a run whose tank is a corpse
9b7a991 2026-08-31 feat(gundrak): pre-clear Slad'ran's snake pit before the pull
d7689d5 2026-08-31 fix(assist): resolve assist targets from combat refs, not just getAttackers
79ac083 2026-08-31 fix(events): count a leading MoveTo as a started event
3905079 2026-08-31 feat(gundrak): author map 604 - roster, five events and the forced crossing
9e23045 2026-08-30 feat(testdeck): dungeon map on the Live page
f312d20 2026-08-30 fix(raid): give the boss stand-down the reach it always claimed
026cf23 2026-08-30 feat(bwl): name the remote aggro the Suppression Rooms crossing tows
b482b14 2026-08-30 fix(bwl): stop the transit gather timing out and the pack clipping the C-bend
6c33511 2026-08-30 fix(nav): stop the off-line rejoin from eating the tick without moving
2f971f3 2026-08-30 fix(nav): fence the Wailing Caverns shortcut wall
5bace3d 2026-08-30 fix(regroup): stop combat regroup muting follower DPS
562809a 2026-08-30 fix(follow): stop the follower trail retreating down ramps
300aafa 2026-08-30 feat(bwl): open Chromaggus' cage and start the Nefarian encounter
064072c 2026-08-30 chore(conf): keep DungeonClear logs off the worldserver console by default
35949ce 2026-08-28 perf(dc): stop re-asking the same expensive question every tick
2187ecc 2026-08-28 fix(violet-hold): the tank assists the wave instead of walking home
0eb9b85 2026-08-28 fix(raid): make the pre-boss muster's timeouts reachable
51c4434 2026-08-28 fix(move): never walk at a destination no route arrives at
1125dd5 2026-08-28 fix(nav): stop reading corridor off a synthesised joining leg
2b3f987 2026-08-28 feat(bwl): cross the Suppression Rooms as a transit, not a clear
13a445c 2026-08-28 feat(bwl): the raid starts Vaelastrasz when it is ready
dc14592 2026-08-28 feat(testdeck): shelve the Launch catalogue by expansion and raids
e20b69c 2026-08-28 fix(bwl): keep the raid off Razorgore in phase 1, and off the runner's channel
db3d531 2026-08-28 fix(bwl): hold the raid at the camp for the whole Razorgore egg run
80e9553 2026-08-28 fix(bwl): pull Grethok like a boss and harden the egg-run camp and runner
60fcca3 2026-08-28 feat(bwl): camp the raid at the foot of the orb during the egg run
1d85a79 2026-08-28 feat(raid): cap the pre-boss muster at 60s and cancel the buff round
810eef6 2026-08-28 feat(dc): own raid target exclusions, starting with Razorgore
c2de331 2026-08-28 feat(bwl): drive Razorgore's orb and egg run
8bfdf1f 2026-08-28 fix(mc): see script-summoned bosses, ignore Molten Core's fire doodads
a3a72e4 2026-08-27 feat(testdeck): raid-size support - launch, plans, roster, history
69e8da0 2026-08-27 feat(raid-mc): Molten Core clear data - map 409, the Plan E1 pilot
3f6ac12 2026-08-27 feat(raid-harness): size=N test runs - raid comps, raid groups, bind hygiene
4a58dfc 2026-08-27 feat(raid-muster): pre-boss full-stop - stage, top off, rebuff, release
1c9b31f 2026-08-27 feat(raid-scale): quorum readiness, parallel rez, raid wipe regroup, formations
68ebd01 2026-08-27 feat(raid-core): raid difficulty decode, run mode, and boss stand-down
6074568 2026-08-27 fix(lint): keep the determinism guard's RNG pattern out of two comments
e8c0465 2026-08-27 feat(violet-hold): clear support for map 608
74d34ff 2026-08-27 feat(test-run): default the remaining WotLK dungeons to level 80
2b0488d 2026-08-27 fix(rez): survive an instance that refuses every resurrect
3995be7 2026-08-26 feat(draktharon): clear support for map 600
dcdd0b9 2026-08-26 feat(ahnkahet): clear support for map 619
fd53850 2026-08-26 fix: drop unused constexpr capture in IsEngaged lambda
```

## Commits mentioning breaking, rename, remove, deprecate, config, sql

```
93f1a6e 2026-11-09 refactor: the leader is always playerbots' main tank, drop DungeonClear.LeaderElection
484c802 2026-11-07 fix(ci): patch upstream core's missing <utility> before the gtest build
da95604 2026-11-03 fix: LeaderElection reads anything but 1 as 0, and says where mode 1 differs
606a38c 2026-10-26 feat(bfd): Blackfathom Deeps - the jump puzzle, the Sarevess passage, the Fires of Aku'mai
b2b5b6c 2026-10-20 feat(ubrs): The Beast on a camp south of his evade line, Drakkisath's room pre-clear
4dde85f 2026-10-20 feat(ubrs): cross the Rookery on an authored lane, clear of the egg traps
7960d49 2026-10-20 feat(ubrs): Dragonspine Door and Dragonspire Hall events
a712753 2026-10-19 fix(combat): unseen attackers no longer keep the phantom-combat hatch shut
75c1c05 2026-10-16 fix(deadmines): anchor Sneed on Sneed's Shredder so he is in the roster (#40)
da0bdfb 2026-10-12 fix(gate): apply food/worldbuff on dungeon entry only, never strip worldbuff
a139da2 2026-10-10 fix(build): name exclusion pools under both enumerator spellings
d224254 2026-10-07 fix(build): read PlayerbotAIConfig under both member spellings
60f3d98 2026-10-01 feat(nav): support mod-playerbots #2747 movement
86e2cca 2026-09-28 fix(testrun): harness bots no longer count against MaxAddedBots
a4220dd 2026-09-28 fix(msvc): rename `near` local in DcRezRecovery
1843f5c 2026-09-28 feat(kara): play Echo of Medivh's chess game; Prince behind Chess
cd92565 2026-09-25 fix(compat): build on the upstream-shaped playerbots core
fbaaf0d 2026-09-18 fix(test): drop the GetPlayerbotsDBRevision mock the core no longer declares
29c53fd 2026-09-13 feat(oculus): implement The Oculus (map 578)
b7338bc 2026-09-07 feat(pos): implement Pit of Saron (map 658)
c32a384 2026-09-05 fix(addon): drop the all-in-one BuildChatPacket overload
bd8b33a 2026-09-05 fix(advance): drop two dead symbols in DcAdvanceAction
b0884fd 2026-09-03 tune(dungeonqueuefill): the default concurrent-fill cap is 3, not 2
0e07e06 2026-09-03 fix(tools): the determinism guard no longer fails on its own explanation
eb95a1a 2026-09-03 feat(dungeonqueuefill): fill a Dungeon Finder queue with bots instantly
919cf22 2026-09-01 feat: DungeonClear.Enable master switch
3905079 2026-08-31 feat(gundrak): author map 604 - roster, five events and the forced crossing
810eef6 2026-08-28 feat(dc): own raid target exclusions, starting with Razorgore
a3a72e4 2026-08-27 feat(testdeck): raid-size support - launch, plans, roster, history
e8c0465 2026-08-27 feat(violet-hold): clear support for map 608
dcdd0b9 2026-08-26 feat(ahnkahet): clear support for map 619
```

## Config keys (.conf.dist)

Keys pinned: 94, candidate: 118

Raw: removed 0, added 24

Keys affected only by the AiPlayerbot to Playerbots prefix rename: 0
Every one of these must be renamed in the mounted conf, or it is silently ignored.

### Really removed (after the rename is factored out): 0
```
```
### Really added (after the rename is factored out): 24
```
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.Enable
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.GearIlvl
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.GearQuality
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.HealersPerSide
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.LevelSpread
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.LogoutOnRelease
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.MatchTimeoutSec
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.MaxConcurrent
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.MinPlayerLevel
mod_dungeon_clear.conf.dist	DungeonClear.BgQueueFill.SetupTimeoutSec
mod_dungeon_clear.conf.dist	DungeonClear.DungeonQueueFill.AutoClear
mod_dungeon_clear.conf.dist	DungeonClear.DungeonQueueFill.Enable
mod_dungeon_clear.conf.dist	DungeonClear.DungeonQueueFill.GearIlvl
mod_dungeon_clear.conf.dist	DungeonClear.DungeonQueueFill.GearQuality
mod_dungeon_clear.conf.dist	DungeonClear.DungeonQueueFill.LogoutOnRelease
mod_dungeon_clear.conf.dist	DungeonClear.DungeonQueueFill.MatchTimeoutSec
mod_dungeon_clear.conf.dist	DungeonClear.DungeonQueueFill.MaxConcurrent
mod_dungeon_clear.conf.dist	DungeonClear.DungeonQueueFill.MinPlayerLevel
mod_dungeon_clear.conf.dist	DungeonClear.DungeonQueueFill.SetupTimeoutSec
mod_dungeon_clear.conf.dist	DungeonClear.Enable
mod_dungeon_clear.conf.dist	DungeonClear.Lab.MaxParties
mod_dungeon_clear.conf.dist	DungeonClear.TestRun.Plan.CheckpointMin
mod_dungeon_clear.conf.dist	DungeonClear.TestRun.Plan.ResetGuardMin
mod_dungeon_clear.conf.dist	DungeonClear.UnreachableCombatPurgeSecs
```

### Removed keys that ashenvale's config snapshot actually sets

server-config/ is empty, cross-check skipped. Copy the confs in (SETUP.md step 3) and rerun.

## Database files added (A) or modified (M). Added update files are one-way migrations; whether a modified base file is re-applied to an existing DB is not verified

```
```

## Changed files, summary

```
 499 files changed, 120687 insertions(+), 2806 deletions(-)
```

## Not covered by this script (judge by hand, see docs/UPDATE-EVALUATION.md)

- Whether the other pinned modules still compile against the candidate
- Behaviour changes inside code with the same config keys
- Whether the server's mounted confs use any removed key
