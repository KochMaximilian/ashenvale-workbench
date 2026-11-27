# Local patches to mod-playerbots

mod-playerbots on ashenvale is the pinned commit `8d9f6aa` (see `scripts/pins.txt`) plus these patches, applied in order. `git status --short` inside `~/azerothcore-wotlk/modules/mod-playerbots` on ashenvale shows the files they touch as modified.

Status 2026-11-27: all three built and running on ashenvale since 22:41 UTC (image `e7907c64a604`). 0001 first went live at 20:18 UTC, 0002 at 22:18 UTC. Rollback tags on ashenvale: `pre-teleportfix-20261127` (before 0001), `pre-concentrate-20261127` (before 0002), `pre-racefilter-20261127` (before 0003).

## 0001-teleport-after-level-adjust.patch

Teleports a random bot to a level-appropriate zone right after the level-bracket system changes its level (`RandomBotLevelMgr::AdjustBotToRange`).

Why: without it, a bot changed to a low level stays where it was (for example a level 3 bot in Silithus) until its next random teleport. That teleport only fires while the bot is idle (`RandomPlayerbotMgr::ProcessBot`), so it can take hours. Live data 2026-11-27: 31 of 41 online level 1-9 bots were in zones far above their level.

Touches: `src/Bot/RandomBotLevelMgr.cpp`.

## 0002-backport-164335f-concentrate-in-player-zone.patch

Backport of upstream commit `164335f` (2026-09-04, "feat: concentrate random bots in players' current zone (opt-in)"). When a bot teleports for its level, it prefers level-appropriate spots in an open-world zone where a real (non-GM) player is. Off unless `AiPlayerbot.RandomBotConcentrateInPlayerZone = 1` is set in the mounted `playerbots.conf`. Read only at startup.

The upstream commit applied unchanged except one header hunk: the declaration line is identical, only the surrounding context differs in this older version.

Touches: `conf/playerbots.conf.dist`, `src/Bot/RandomPlayerbotMgr.cpp`, `src/Bot/RandomPlayerbotMgr.h`, `src/PlayerbotAIConfig.cpp`, `src/PlayerbotAIConfig.h`.

Switched on in the mounted `module-conf/playerbots.conf` on 2026-11-27 (together with 750 bots).

## 0003-skip-blocked-races-and-dk-for-random-bots.patch

Random bots never use a character whose race the server blocks for character creation (`CharacterCreating.Disabled.RaceMask`, on ashenvale Blood Elf and Draenei), nor a Death Knight while `AiPlayerbot.DisableDeathKnightLogin` is set. Checked in both places a bot enters the world: when new bots are picked (`AddRandomBots`) and when bots that were online before a restart are restored (`GetBots`, which had no filter at all before).

Why: new bot characters already skip blocked races, but older bot characters created before the race block existed kept being logged in. Measured 2026-11-27: 97 Blood Elf and Draenei bots online before the change, 0 after (and 0 Death Knights). Nothing is deleted; when races are unlocked later via the race mask, those bots come back without a code change.

Touches: `src/Bot/RandomPlayerbotMgr.cpp`. Applies after 0002 (same file).

## Applying to a fresh checkout

This repo lives on the WSL machine, not on ashenvale, so the patch files have to be copied to the server first (from WSL):

```bash
scp ~/ashenvale-workbench/patches/mod-playerbots/0001-teleport-after-level-adjust.patch ~/ashenvale-workbench/patches/mod-playerbots/0002-backport-164335f-concentrate-in-player-zone.patch ~/ashenvale-workbench/patches/mod-playerbots/0003-skip-blocked-races-and-dk-for-random-bots.patch ashenvale:/tmp/
```

Then on ashenvale, in order, each checked before it is applied:

```bash
cd ~/azerothcore-wotlk/modules/mod-playerbots && git apply --check /tmp/0001-teleport-after-level-adjust.patch && git apply /tmp/0001-teleport-after-level-adjust.patch && git apply --check /tmp/0002-backport-164335f-concentrate-in-player-zone.patch && git apply /tmp/0002-backport-164335f-concentrate-in-player-zone.patch && git apply --check /tmp/0003-skip-blocked-races-and-dk-for-random-bots.patch && git apply /tmp/0003-skip-blocked-races-and-dk-for-random-bots.patch && git status --short
```

All three were checked with `git apply --check` and compiled against the pinned tree on 2026-11-27.

## At the playerbots update

Check whether upstream already contains each change. 0002 is upstream since `164335f`, so it is dropped when updating past that commit. 0001 and 0003: not checked yet whether upstream fixed these.
