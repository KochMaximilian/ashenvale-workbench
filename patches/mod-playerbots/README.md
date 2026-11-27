# Local patches to mod-playerbots

mod-playerbots on ashenvale is the pinned commit `8d9f6aa` (see `scripts/pins.txt`) plus these patches, applied in order. `git status --short` inside `~/azerothcore-wotlk/modules/mod-playerbots` on ashenvale shows the files they touch as modified.

Status 2026-11-27: 0001 built and running since 20:18 UTC (image `6cee25440ded`). 0002 applied to the source on ashenvale, not built yet.

## 0001-teleport-after-level-adjust.patch

Teleports a random bot to a level-appropriate zone right after the level-bracket system changes its level (`RandomBotLevelMgr::AdjustBotToRange`).

Why: without it, a bot changed to a low level stays where it was (for example a level 3 bot in Silithus) until its next random teleport. That teleport only fires while the bot is idle (`RandomPlayerbotMgr::ProcessBot`), so it can take hours. Live data 2026-11-27: 31 of 41 online level 1-9 bots were in zones far above their level.

Touches: `src/Bot/RandomBotLevelMgr.cpp`.

## 0002-backport-164335f-concentrate-in-player-zone.patch

Backport of upstream commit `164335f` (2026-09-04, "feat: concentrate random bots in players' current zone (opt-in)"). When a bot teleports for its level, it prefers level-appropriate spots in an open-world zone where a real (non-GM) player is. Off unless `AiPlayerbot.RandomBotConcentrateInPlayerZone = 1` is set in the mounted `playerbots.conf`. Read only at startup.

The upstream commit applied unchanged except one header hunk: the declaration line is identical, only the surrounding context differs in this older version.

Touches: `conf/playerbots.conf.dist`, `src/Bot/RandomPlayerbotMgr.cpp`, `src/Bot/RandomPlayerbotMgr.h`, `src/PlayerbotAIConfig.cpp`, `src/PlayerbotAIConfig.h`.

## Applying to a fresh checkout

This repo lives on the WSL machine, not on ashenvale, so the patch files have to be copied to the server first (from WSL):

```bash
scp ~/ashenvale-workbench/patches/mod-playerbots/0001-teleport-after-level-adjust.patch ~/ashenvale-workbench/patches/mod-playerbots/0002-backport-164335f-concentrate-in-player-zone.patch ashenvale:/tmp/
```

Then on ashenvale, in order, each checked before it is applied:

```bash
cd ~/azerothcore-wotlk/modules/mod-playerbots && git apply --check /tmp/0001-teleport-after-level-adjust.patch && git apply /tmp/0001-teleport-after-level-adjust.patch && git apply --check /tmp/0002-backport-164335f-concentrate-in-player-zone.patch && git apply /tmp/0002-backport-164335f-concentrate-in-player-zone.patch && git status --short
```

Both were checked with `git apply --check` and compiled against the pinned tree on 2026-11-27.

## At the playerbots update

Check whether upstream already contains each change. 0002 is upstream since `164335f`, so it is dropped when updating past that commit. 0001: not checked yet whether upstream fixed this.
