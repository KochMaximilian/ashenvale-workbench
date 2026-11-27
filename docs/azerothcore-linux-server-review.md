# Repo review: catastrophic-impact/azerothcore-linux-server

Reviewed 2026-11-23 against commit `3e3ae8d` (cloned, files read, not from README only).
Source: https://github.com/catastrophic-impact/azerothcore-linux-server

## What the repo is
- Portable one-script WotLK 3.3.5a build: Playerbot fork + modules, garrisons, pet battles, shop, jukebox (Lua on mod-ale), Electron launcher, Go admin TUI.
- "Tuning" = gameplay rates + playerbot behaviour only. No MySQL, sysctl, or performance tuning.
- `recommended/` layer: XP x4, drops x2, rep x5, skills x5, 300 bots, `Warden.Enabled = 0`, relaxed instances. Opposite of the vanilla lock.

## TAKE

### 1. Override-file pattern (pattern, not their script)
- Their `tools/apply_overrides.py`: copy stock `.dist`, replace only listed keys. Idempotent, diffable.
- Weak script: unknown key appended silently (typo = no effect, no warning), no tests, no error handling.
- Ashenvale version, Ansible-native: copy `.dist` -> `ansible.builtin.assert` every override key exists in `.dist` (fail fast) -> `ansible.builtin.lineinfile` per key from vars.
- Fixes the configuration-drift problem in CONFIG-SURFACE-AUDIT.md.

### 2. mod-rndbot-buffs
- Idle rndbots buff nearby real players (Fortitude, Divine Spirit, Shadow Protection, Arcane Intellect, druid, paladin).
- ~400 lines, every behaviour behind config. Casts by spell name via playerbots `CastSpell`, so only spells in the bot's own spellbook.
- Not verified: rank selection inside playerbots `CastSpell`.
- Risk: uses playerbots internal API, may not compile on an older playerbots. New module = image rebuild.
- Repo: https://github.com/Rockhopper1776/mod-rndbot-buffs (pinned `248b60c`)

### 3. RandomBotConcentrateInPlayerZone = 1 (stock 0)
- **Status 2026-11-26: BLOCKED.** Option does not exist in ashenvale's playerbots (`8d9f6aa`, 2026-08-14). Needs the playerbots update (see Status below).
- Teleports rndbots into level-appropriate open-world zones holding a real (non-GM) player. Stock comment: best paired with SyncLevelWithPlayers (already on).
- Watch: single-threaded map update. Measure tick vs baseline (p95 52-59ms).

### 4. LevelBrackets.Dynamic.UseDynamicDistribution = 1 (stock 0)
- **Status 2026-11-26: DONE.** Set with `RealPlayerWeight = 2.0`, `SyncFactions` left 0. Values in ashenvale-master-reference.md section 3.
- Re-weights existing brackets toward levels with real players. Formula weight via `RealPlayerWeight` (stock 1.0, repo uses 10.0).
- Compatible: ashenvale already has LevelBrackets enabled, NumRanges 6, capped at 60, Pct sums to 100 (CONFIG-SURFACE-AUDIT.md).
- Repo also sets `Dynamic.SyncFactions = 1`, `CheckFrequency = 60`, `FlaggedProcessLimit = 25`. Read comments before copying.

## NOTHING TO ADD
- `PvpProhibitedZoneIds` / `PvpProhibitedAreaIds`: bots do not start PvP or defend themselves in listed places. Already active at stock default, relevant for RPPVP (`GameType=8`). Repo only removed area `251` from the stock list (zone not verified, do not copy).

## SKIP
- `mod-gm-realmfirst-fix`: blocks Realm First for GM accounts / GM mode only. Not relevant on a normal account, costs a rebuild.
- All `recommended/` rates, heroic chars, dual spec, instance relaxing: break the vanilla lock.
- `Warden.Enabled = 0`: no anti-cheat, bad with friend access.
- Garrison / pet battle / shop / jukebox Lua: WotLK-era, big surface, out of scope.
- `transmog-plus-skip-bots.patch`: only if transmog is added.
- Their launcher/TUI architecture: local process spawning, no agent, WoW-only. Feature list only (see ashenvale-launcher-plan.md).

## Status 2026-11-26: playerbots update (path B, not started)
- Ashenvale: playerbots `8d9f6aa` (2026-08-14), `AiPlayerbot.` prefix (881 keys). Prefix check below is DONE.
- Upstream renamed `AiPlayerbot.*` to `Playerbots.*` in October 2026. A conf with old keys is ignored entirely (mod-llm-chatter CHANGELOG, 2026-11-08). Update = rename every mounted key or all settings fall back to defaults.
- Unlocks: `RandomBotConcentrateInPlayerZone`, current mod-llm-chatter (RP bot chat, https://github.com/Hokken/mod-llm-chatter, follows latest playerbots).
- Alternative (path A): pin mod-llm-chatter to an August 2026 commit (latest of August `3ad1cb3`). Compile against `8d9f6aa` not verified.
- mod-llm-chatter README: small local models may not follow its structured output, recommends fast cloud models (cost per message).

## OPEN CHECKS (before any change)
- Option prefix: repo's playerbots (`05a1f6f`) uses `Playerbots.*` (895 lines, 0 `AiPlayerbot.*`). Ashenvale docs use `AiPlayerbot.*`. Check own build:
  ```
  docker exec ac-worldserver sh -c 'F=/azerothcore/env/dist/etc/modules/playerbots.conf.dist; grep -cE "^AiPlayerbot\." $F; grep -cE "^Playerbots\." $F; grep -E "ConcentrateInPlayerZone|UseDynamicDistribution" $F'
  ```
  No Concentrate / Dynamic line = playerbots too old, update first.
- autobalance removal (asked 2026-09-09, never confirmed): `ls ~/azerothcore-wotlk/modules/` and `docker compose logs ac-worldserver | grep -ci autobalance` should show no folder and `0`.
