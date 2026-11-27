# mod-ashenvale-welcome

Shows the realm's login message to every real player at every login, as ordinary system chat lines.

## Why it exists

The 3.3.5a clients on ashenvale receive the core's MOTD packet (`SMSG_MOTD`) but do not display it. Tested 2026-11-27 with `Server.LoginInfo = 1`: a system message sent right after the MOTD, through the same `SendPacket` and connection, displayed; the MOTD did not. System messages sent at login display reliably, which is how the other modules' login lines appear.

## What it does

- Hooks `OnPlayerLogin` (the same hook the other modules use for their login lines).
- Skips playerbots (`WorldSession::IsBot()`), since they have no client.
- Reads the current MOTD from the core (`sMotdMgr->GetMotd(locale)`), splits it at every `@`, skips empty parts, and sends each part as one system chat line.
- No config file, no SQL, no database writes.

## Changing the text

Same as before, because the text still comes from `acore_auth.motd`:

1. Console: `server set motd 1 enUS` followed by the new text (`@` = new line).
2. Console: `reload motd` (on this build, `server set motd` does not update the in-memory copy).

## Side effect

The core still sends the MOTD packet too. A client that does display `SMSG_MOTD` would show the text twice. Not observed on any ashenvale client so far.

## Install / remove

The folder name must be exactly `mod-ashenvale-welcome`: the core's module loader calls `Addmod_ashenvale_welcomeScripts()`, derived from the folder name.

- Install: copy this folder to `~/azerothcore-wotlk/modules/`, rebuild the worldserver image, recreate the container.
- Remove: delete the folder, rebuild, recreate.

Not managed by the Ansible role yet (the role clones the four upstream modules only).

## Verified (2026-11-27)

- Syntax and type check with clang against the pinned core `efe123f` headers: no errors, no warnings with `-Wall -Wextra`. A deliberately broken copy failed the same check, so the check is real.
- Core style checker `apps/codestyle/codestyle-cpp.py`: all checks passed.
- Built into the worldserver image and running on ashenvale since 2026-11-27 16:08 UTC (image `b00c55c67244`, then `6cee25440ded`). Display in game not yet confirmed.
