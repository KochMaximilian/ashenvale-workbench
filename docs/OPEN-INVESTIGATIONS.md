# ashenvale: open investigations

State file for the problems currently being worked on. When one closes, update this file in the same session and move the result into `ashenvale-master-reference.md`.

Last updated: 2026-11-26.

---

## 1. Login message (MOTD) never displays

**Symptom:** at login, the chat shows the module lines ("Individual Progression: enabled", the mod-playerbots line, "configured with 500 bots") but no MOTD. Not even the core-appended "This server runs on AzerothCore" line. Max reports it has never shown, also before today's change.

**Proven so far (2026-11-26):**

| Check | Result |
|---|---|
| `acore_auth.motd` | realm 1 row holds the narrator text; realm -1 holds the default |
| `RealmID` in worldserver.conf | 1, matches |
| `motd_localized` | empty, fine (falls back to enUS) |
| Server memory | after `reload motd`, `.server motd` prints the text for all locales incl. deDE |
| In-game `.server motd` | displays (raw text with `deDE:` label and literal `@`, expected for that admin view) |
| `CharacterHandler.cpp` (this tree) | sends `sMotdMgr->GetMotdPacket(...)` unconditionally at login, lines ~843 and ~1173 |
| `MotdMgr::CreateWorldPacket` (this tree) | builds SMSG_MOTD, splits on `@`, appends the AzerothCore line, line count first |
| Modules (playerbots, IP, ahbot, dungeon-clear) | none touch MOTD (checked in a newer pinned copy of the same modules, not this tree's copies) |
| Client addons | none installed |
| Awesome WotLK (`dinput8.dll`) | renamed away, still no MOTD |

**Not yet checked:**
- Whether the running image was actually built from this tree (compare `docker image inspect` created date with the source commit date 2026-08-14 and module dates).
- Whether the packet actually leaves the server. `PacketLogFile` in worldserver.conf can log packets (read its comment block first, and turn it back off afterwards).
- Client side: chat tab message settings for the General tab, a fresh `WTF` folder, a friend's client (`WhoDatChino`), the vanilla MPQs `patch-V`, `Patch-J`, `Patch-U` (Max considers the patches unlikely).

**Known workaround if unresolved:** module lines at login DO show, because they are sent as normal system messages on login. A small module (or an OnLogin script) sending the welcome text the same way would display. Needs a rebuild.

---

## 2. Start zones feel empty, bots not near the player

**Goal (Max):** density around the player, enough to feel lively but not so much that questing is blocked; cities, hubs and towns busy.

**Changes applied 2026-11-26** (`module-conf/playerbots.conf`, verified inside the container):
- `AiPlayerbot.RandomBotEmote = 1`
- `AiPlayerbot.RandomBotSayWithoutMaster = 1`
- `AiPlayerbot.LevelBrackets.Dynamic.UseDynamicDistribution = 1`
- `AiPlayerbot.LevelBrackets.Dynamic.RealPlayerWeight = 2.0`

**Data, 2026-11-26 ~21:00, Max on a fresh level 1 tauren in Mulgore:**
- 501 online (500 bots + Max), only 48 at level 1 to 10, max level 59.
- Low-level bots by zone: 139 (8), 28 (6), 46 (6), 215 Mulgore (5 incl. Max), 1377 (3), 1637 (3), 1 (3). Zone IDs other than 215 are not verified; 139/28/46 were believed to be high-level zones, suggesting freshly level-reset bots waiting for their next teleport.

**Current values (verified):**
- `LevelBrackets.CheckFrequency = 300`, `CheckFlaggedFrequency = 15`, `FlaggedProcessLimit = 5` (limit applies to flagged bots only, per the comment)
- `MinRandomBotTeleportInterval = 3600`, `MaxRandomBotTeleportInterval = 18000` (bots move zones every 1 to 5 h)
- `BotActiveAlone = 35`, `BotActiveAloneDurationSeconds = 30`, `ForceWhenInRadius = 150`, `ForceWhenInZone = 1`, `ForceWhenInMap = 0`, `ForceWhenIsFriend = 0`, `ForceWhenInGuild = 1`
- `RandomBotGroupNearby = 0`

**Not available in this build:** `RandomBotConcentrateInPlayerZone` (only in the newer, renamed playerbots).

**Proposed, NOT applied:** teleport interval 900 / 3600 (15 to 60 min). Trade-off: every bot teleports ~4 to 5x as often, more load, bots near the player leave sooner. Measure tick time against the baseline after.

**Not yet checked:**
- `LevelBrackets.Enabled` in the mounted conf (the audit says enabled, re-verify).
- How `SyncLevelWithPlayers = 1` behaves with a single level 1 player online.
- Comments for `RandomBotGroupNearby` and the `BotActiveAlone*` options (read before changing).
- Re-run the bot distribution query after 30 to 60 min to see if `lvl_1_10` rises.

---

## 3. Playerbots update (path B), not started

See `azerothcore-linux-server-review.md`, section "Status 2026-11-26". Unlocks `RandomBotConcentrateInPlayerZone` and current mod-llm-chatter. Requires renaming every `AiPlayerbot.` key to `Playerbots.` or all playerbots settings silently fall back to defaults. Needs a backup and rollback plan before starting.

### Update evaluation, 2026-11-27 (reports in `docs/update-reports/`, script output, assessment not done yet)

Pins collected on ashenvale 2026-11-27. `git status` shows no modified tracked files, so the server builds from unmodified upstream commits.

| Repo | Running | Upstream HEAD | Commits | Config keys | SQL |
|---|---|---|---|---|---|
| core (mod-playerbots/azerothcore-wotlk) | efe123f, 2026-08-14 | be923cb, 2026-11-20 | 1099 | 6 removed, 3 added | 437 new update files (431 world, 3 characters, 3 auth) |
| mod-playerbots | 8d9f6aa, 2026-08-14 | 63a27bf, 2026-11-20 | 238 | 882 renamed (AiPlayerbot to Playerbots), 7 removed, 18 added | 12 new |
| mod-individual-progression | df10164, 2026-07-07 | e179555, 2026-11-04 | 13 (all fixes) | 1 added | 8 base files modified, 0 new |
| mod-dungeon-clear | 0ed117b, 2026-08-19 | dc447a0, 2026-11-22 | 197 | 24 added | 0 |
| mod-ah-bot-plus | f685832 | same | 0 | | already current |

Flags for the manual assessment:
- **Core and playerbots must move together.** Core commit `f15ad949` (2026-09-18) "Strip Playerbot database core changes": playerbots DB handling moved out of the core. The `AC_PLAYERBOTS_DATABASE_*` env vars in the override may change meaning or name (not verified).
- **Core breaking change:** `b1c193dc` (2026-10-31) "Move acore_string to rows (breaking change)". Impact on ashenvale not assessed.
- **Removed core keys that the mounted worldserver.conf contains:** `Channel.ModerationGMLevel`, `CloseIdleConnections` (also forced via `AC_CLOSE_IDLE_CONNECTIONS` in the base compose), `InstantLogout`, `Rate.Loyalty`, `SessionAddDelay`. Plus `EnableTOTP` in authserver.conf (not mounted). What replaces each: not assessed.
- **`CharacterHandler.cpp` changed** (~527 lines). Relevant to the MOTD investigation if the update happens.
- **individual-progression `acaa9b3`**: "stop querying the login database on every damage and heal event", a per-hit cost on the saturated thread. Low-risk module update on its own, but compatibility with the old core is not verified.
- Not verified: whether a modified module **base** SQL file is re-applied to an existing database.

### Side finding: autobalance

`mod-autobalance/` sits in the repo root, not in `modules/`. Only `modules/` is compiled, so it is most likely not in the current build. Definitive check still owed: `docker compose logs ac-worldserver | grep -ci autobalance` returns 0.
