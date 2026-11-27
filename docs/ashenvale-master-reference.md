# ashenvale WoW server: master reference

Single source of truth for the ashenvale AzerothCore server: config values, Ansible role, AH filters, release runbook, open projects. Pairs with `ashenvale-vanilla-config-and-commands.md` (command detail) and the Ansible repo.

---

## 1. Host + access

- VM 200, 192.168.1.214, on majula (Proxmox 192.168.1.200:8006). `on_boot = false`.
- Start: Proxmox UI start button OR `ssh majula "qm start 200"`. Docker `restart: unless-stopped` auto-returns containers on boot. worldserver ~ a few min to init.
- Stop: stop the VM (frees majula RAM/CPU). Containers stop with it.
- Root/DB pw in `~/azerothcore-wotlk/.env` (DOCKER_DB_ROOT_PASSWORD). Never in git; in Ansible via vault (`vault_ac_db_password`).
- Client 3.3.5a (ChromieCraft source). realmlist: `set realmlist 192.168.1.214`. Launch Wow.exe directly.

## 2. Stack

- AzerothCore Playerbot fork + Docker Compose. `~/azerothcore-wotlk`.
- Modules: mod-playerbots, mod-individual-progression, mod-dungeon-clear, mod-ah-bot-plus. (autobalance tried + removed.)
- Auctioneer char: Gilderoy, GUID 1008 (non-bot).
- Keira3 connected to acore_world (user keira@%, LAN only).

## 3. Config values (current = vanilla lock)

Env vars in docker-compose.override.yml (pattern: AiPlayerbot.Foo -> AC_AI_PLAYERBOT_FOO):

| Setting | Value | Meaning |
|---|---|---|
| MAX_PLAYER_LEVEL | 60 | level cap |
| INDIVIDUAL_PROGRESSION_PROGRESSION_LIMIT | 0 | vanilla content only |
| DISABLE_DEATH_KNIGHT_LOGIN | 1 | no DK bots |
| CHARACTER_CREATING_DISABLED_RACE_MASK | 1536 | BE+Draenei. **Blocks player creation: verified 2026-11-23** (friend account `WhoDatChino` could not create either race). Does NOT stop bots (see gaps) |
| LIMIT_TALENTS_EXPANSION | 1 | era talents |
| RANDOM_BOT_MAPS | 0,1 | EK+Kalimdor only |
| MIN/MAX_RANDOM_BOTS | 10 / 50 | bot pool |
| DISABLE_RANDOM_LEVELS + RANDOMBOT_STARTING_LEVEL | 1 / 1 | bots start lvl 1 |
| SYNC_LEVEL_WITH_PLAYERS | 1 | bots match player level |
| NON_COMBAT_STRATEGIES + RANDOM_BOT_NON_COMBAT_STRATEGIES | +dungeon clear | dungeon-clear on |
| ENABLE_PLAYER_SETTINGS | 1 | per-char progression saves |
| DBC_ENFORCE_ITEM_ATTRIBUTES | 0 | vanilla item stats |
| INDIVIDUAL_PROGRESSION_ENABLE / STARTING_PROGRESSION | 1 / 0 | module on, start at tier 0 |

ah-bot (mounted conf ahbot-conf/mod_ahbot.conf):

| Setting | Value | Meaning |
|---|---|---|
| EnableSeller / Buyer.Enabled | true / true | sell + buy |
| GUIDs | 1008 | Gilderoy |
| Alliance/Horde MinItems=MaxItems | 2000 | per-faction target |
| Neutral Min=Max | 500 | neutral target |
| ListedItemLevelRestrict.Enabled / MaxItemLevel | true / 92 | item-level cap (leaky) |
| EquipItemUseOrEquipLevelRestrict.Enabled / MaxLevel | true / 60 | REQUIRED-level cap (the accurate vanilla filter) |

Note: item level != required level. The required-level cap (=60) is the accurate "vanilla gear only" filter; item-level 92 alone leaked lvl 70-75 gear.

### playerbots additions 2026-11-26 (mounted conf module-conf/playerbots.conf)

Read against the comments in the running build's `playerbots.conf.dist`. Verified inside the container after restart (all four lines read back). Backup: `playerbots.conf.bak-2026-11-26`.

| Setting | Value | Meaning |
|---|---|---|
| AiPlayerbot.RandomBotEmote | 1 | bots emote |
| AiPlayerbot.RandomBotSayWithoutMaster | 1 | masterless bots say their lines (say = speech bubbles; client needs chat bubbles on) |
| AiPlayerbot.LevelBrackets.Dynamic.UseDynamicDistribution | 1 | bracket % recalculated from real players' levels; overrides the conf Pct split, ranges stay |
| AiPlayerbot.LevelBrackets.Dynamic.RealPlayerWeight | 2.0 | solo: ~32% of faction bots in own bracket vs 16.7% even (6 brackets, formula from the conf comment) |

- Not verified yet in game: bubbles appear, chat volume acceptable, bracket fill builds up. If too spammy, turn `SayWithoutMaster` off first.
- Build facts found: playerbots commit `8d9f6aa` (2026-08-14), prefix `AiPlayerbot.` (881 keys). `RandomBotConcentrateInPlayerZone` does NOT exist in this build.
- Not verified: whether the Ansible role templates `module-conf/playerbots.conf`. If not, these values exist only on the host.

### Login message (MOTD), set 2026-11-26

DB state, not config: `acore_auth.motd`, realm 1, `enUS` (German clients fall back to enUS). Set via console `server set motd 1 enUS <text>`, `@` = new line. Shown on every login. Narrator voice, sets up the story.

```
Welcome to Ashenvale, traveller. The world is young, the roads are dangerous, and not every debt in Azeroth is paid in gold.@Whispers speak of a gnome in Darkshire who trades in silk, enchantments and favours. Some say he is only a merchant. Some say otherwise.@Your story begins now. Mind the shadows.
```

Wording verified 2026-11-26: console `server motd` prints this text for all locales (fallback to enUS).

**On this build, `server set motd` writes the DB but does NOT update the in-memory cache.** Login keeps showing the old message until a reload. After every change, run in the console: `reload motd` (or restart the worldserver, which loads the DB on start). Found 2026-11-26: DB row correct (`realmid 1`, `RealmID = 1`) but login showed nothing until `reload motd`.

## 4. Ansible role (homelab-ansible, KochMaximilian/homelab-ansible)

Role `azerothcore` reproduces the config. `git`->base role, `7zip`->azerothcore role.

Files:
- `roles/azerothcore/defaults/main.yml` - all values as vars (ac_max_player_level, ac_race_mask, ac_ahbot_*, ac_ahbot_max_equip_level, etc.)
- `roles/azerothcore/templates/docker-compose.override.yml.j2` - the 21-var override
- `roles/azerothcore/templates/mod_ahbot.conf.j2` - FULL conf (dist-derived, values templated). NOT minimal - the exclusion lists matter.
- `roles/azerothcore/tasks/main.yml` - 7zip, module clones (4), .env + override + ahbot conf render, playerbots SQL import (guarded), realmlist.
- `roles/base/tasks/main.yml` - baseline utils + git.

Vault: `~/.homelab-vault-pass` (real pw, chmod 600, outside repo) + `ansible.cfg` `vault_password_file`. Decrypts silently.

Workflow: edit -> `git pull` -> `ansible-playbook -i inventory.ini site.yml --check --diff --limit ashenvale` -> reconcile -> commit -> push (Max pushes).

Check-mode noise (ignore): GPG-key task, mod-playerbots clone (guarded on real run), permission tightening (0664->0640 etc = correct). Real diffs only = actual content drift.

NOT automated (deliberate): server DBC patches (one-time, read-only-volume helper-container), DB-side state (Gilderoy, GM acct, bot wipes, keira user). Config in Ansible; one-shots/data documented.

## 5. Vanilla DBC/MPQ patches (done, manual)

Server DBCs (in read-only volume via helper container): SkillLine, SkillLineAbility, SkillRaceClassInfo, SpellItemEnchantment (from dbc.7z) + Spell.dbc (patch-V.7z). Backups ~/ip-patches/backup-*.dbc.
Client MPQs (WoW/Data): patch-V.mpq (mana), Patch-J.mpq (vanilla login), Patch-U.mpq (HD vanilla loading).
One-time install handles Vanilla AND TBC per-tier automatically. Keep enUS DBC (bots need it).

## 6. Progression: how tier release affects existing chars (researched)

- Per-char TIER = stored per char in character_queststatus_rewarded (hidden quest IDs 66001-66018). Needs EnablePlayerSettings=1.
- Stat/item/spell changes = GLOBAL (SQL to world tables + DBC). Not per-char.
- Raising PROGRESSION_LIMIT = global gate, not a migration. Existing chars advance cleanly; module shows each its tier-appropriate item/stat version.
- Stale-char stat bug = global state not applied when char predated config. Fix = fresh char / .pdump / reapply. NOT the tier system.

## 7. Expansion release runbook (per tier, change knobs together)

Patches are one-time (handle all tiers). Release = flip knobs.

TBC: MAX_PLAYER_LEVEL 70; PROGRESSION_LIMIT up; RACE_MASK 0 (needs DBC reveal too); RANDOM_BOT_MAPS 0,1,530; ah-bot MaxItemLevel 146 + MaxEquipLevel 70.
WotLK: MAX_PLAYER_LEVEL 80; PROGRESSION_LIMIT up; DISABLE_DEATH_KNIGHT_LOGIN 0; RANDOM_BOT_MAPS 0,1,530,571; ah-bot MaxItemLevel 284 + MaxEquipLevel 80.

**Open before WotLK release:** players cannot create Death Knights today (verified 2026-11-23, friend account), but `DISABLE_DEATH_KNIGHT_LOGIN` only covers bots. Which setting or rule blocks player DKs is **not verified**. Find it before the WotLK release, or DKs stay blocked.

Tier map (ProgressionState): 0 start,1 MC,2 Ony,3 BWL/ZG/AQwar,4 preAQ,5 AQwar,6 AQ/Naxx40,7 Naxx40,8 preTBC,9 TBCt1,10 TBCt2,12 Sunwell,13 WotLK,14 Ulduar,15 ToC,16 ICC,17 RubySanctum,18 end.

Test procedure (before real release): fresh char baseline -> Proxmox snapshot -> bump level cap + progression limit -> verify existing char advances + raid unlocks + lower char still blocked -> snapshot revert.

## 8. Known gaps needing the DBC project (no config fix, researched)

Client-side, needs DBC editing (tools: stoneharry/WoW-Spell-Editor, WowDevTools/WDBXEditor, stoneharry/DBC-Editing-Workflow). Doubles as expansion-release reveal mechanism.
- Blood Elf/Draenei removal (bots included - playerbots has NO race-exclude setting)
- Vanilla racials (Perception vs Every Man for Himself - still WotLK)
- Reputation panel later-expansion factions
- Char creator race/class hiding. Confirmed 2026-11-23 from a friend's client: Blood Elf, Draenei and Death Knight are **visible** in the creator but **cannot be created**. Server blocks work; hiding them is the client-side DBC part

## 9. Client as installed (verified 2026-11-22)

Max's client: `F:\Ashenvale_3.3.5a`. Inventory read with PowerShell, not from memory.

| Piece | Files | Notes |
|---|---|---|
| Stock 3.3.5a | `Data\`: common, common-2, expansion, lichking, patch, patch-2, patch-3 MPQs; `Data\enUS\`: stock locale/speech/patch MPQs only | ~14.5 GB in `Data\` |
| Vanilla patches | `Data\patch-V.mpq`, `Patch-J.mpq`, `Patch-U.mpq` | installed (section 5) |
| DXVK | `d3d9.dll` (ProductName `DXVK`, "Direct3D 9 Runtime", file date 2025-08-30 = build date) | D3D9 to Vulkan. Delete `d3d9.dll` to fall back to plain DirectX 9 |
| Awesome WotLK | `dinput8.dll` + `skia.dll`, both written 2026-08-27 20:08:05 | identified by the embedded string `[AwesomeWotlk]` in `dinput8.dll`; loads as a proxy DLL (`Proxied version.dll`). `skia.dll` assumed part of it (same timestamp), not verified from the mod's own files |
| `Wow.exe` | modified 2026-08-27 19:39 | patched in place after install; which patch (4GB LAA likely) not verified |

**NOT installed: Project Reforged HD.** Kept as a considered option: 3.3.5 version, https://projectreforged.github.io/wotlk/. Faithful HD, no WoD/Legion models. Needs WoW Patcher (4GB LAA) + DXVK. Patches B/D/E = one set. Conflict watch if ever added: its UI/login MPQs vs vanilla Patch-J/Patch-U.

Friend copies of the client carry DXVK + Awesome WotLK too. If a friend's game won't start: delete `d3d9.dll` first, then `dinput8.dll` + `skia.dll`.

## 10. Open projects / roadmap

- Ansible fold: verify --check clean + push (IN PROGRESS)
- AH required-level filter: confirm lvl 70-75 items cleared after empty+update
- Fresh-char test: stats/racials/xp
- Tier-release test (snapshot -> release -> verify -> revert)
- DBC "true vanilla client" project (races/racials/reputation/creator)
- Launcher (Tauri, MVP realmlist+launch -> patch mgmt -> auto-update; see ashenvale-launcher-plan.md)
- WireGuard self-hosted (wg-easy on Strato VPS) instead of Tailscale - simpler for friends, likely lower latency, no everyday-traffic interference. Fits Strato rebuild plan.
- Prometheus + Grafana on ashenvale (monitoring, PromQL)
- Homarr start/stop tile (after monitoring)
- mod-player-bot-reset (world flow, check level-setting interaction)
- mod-transmog (UNDECIDED - anachronistic for vanilla)
- Professions (folds into DBC project)
- HC/permadeath research (unblocked now progression done)
- On-demand update pipeline (backup->pull->rebuild->SQL->healthcheck->rollback)
- Glenn RP NPC (Keira3 + SmartAI)
- AzerothCore from-source learning VM (CMake/Boost, then destroy)

## 11. Hard rules (project)

- Max pushes all git. Claude never pushes.
- Verify, never guess. Web-research fast-moving facts.
- No em dashes.
- Teaching mode: explain what + why before commands.
- Config drift caught via --check --diff; docs are source of truth over memory.
