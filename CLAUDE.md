# ashenvale workbench: rules for Claude Code

AzerothCore 3.3.5a, Playerbot fork, Docker Compose, on VM 200 (`ashenvale`, 192.168.1.214, Max's LAN). Vanilla-locked progression server for Max and a few friends.

## Start of every session

1. Run `bash scripts/fetch-source.sh`. It clones the exact core and module commits the server runs into `src/` (gitignored). Read source there, not from memory or upstream `master`.
2. Read `docs/OPEN-INVESTIGATIONS.md`. It is the state file: what is proven, what is not checked yet.
3. Live config snapshots are in `server-config/` (date in `server-config/SNAPSHOT.md`). They can be older than the server.

## You have NO access to the server

This session runs in the cloud and cannot reach Max's LAN. Do not try.

- To learn live state, **write the command for Max** to run on ashenvale and wait for him to paste the output.
- Commands for the server are **read-only first**. Anything that changes state (restarts, config edits, DB writes) needs Max's explicit go and includes a backup step.

## Hard rules

- **Never push.** No `git push`, no PRs, no tags. Commit only when Max asks. Max reviews and pushes by hand.
- **Never guess.** If something is not verified, say "not verified" and check it. Never fill a gap with a plausible answer.
- **Never infer a config option's meaning from its name.** Read its comment block first (`grep -n -B12 "^Option =" file`). Five values were once set wrong this way.
- **No em dashes** in anything you write.
- **Teaching mode.** Max is learning. Before every command: what it does and why, what success looks like, what failure looks like. After anything non-obvious: explain the mechanism and name the concept. When something breaks: explain why first, then the fix.
- **Never put bracket placeholders like `<name>` in a runnable command.** Use real values.
- **Never ask Max to paste a password** or read `.env`. DB access pattern: `docker exec ac-database sh -c 'MYSQL_PWD="$MYSQL_ROOT_PASSWORD" mysql -uroot ...'` (password read inside the container).

## Traps on this server

- **Three override layers.** Env beats file, and modules beat file at runtime (`IndividualProgression.SimpleConfigOverride` sets `WaterBreath.Timer`, `MonsterSight`, `EnablePlayerSettings`, `DBC.EnforceItemAttributes`). `worldserver.conf` alone never tells you the effective value.
- **Mounted confs on the server:** `core-conf/worldserver.conf`, `module-conf/*.conf`, `ahbot-conf/mod_ahbot.conf` under `~/azerothcore-wotlk`. Max edits those on the host and checks the container copy with `docker exec ac-worldserver grep ...`.
- **`docker compose restart` re-reads a mounted conf but does NOT apply volume or port changes.** Spec changes need `docker compose up -d`, which does NOT re-read a mounted conf when the spec is unchanged.
- **Console commands:** Max types them after `docker attach ac-worldserver`. Always remind him: detach with Ctrl+P then Ctrl+Q, never Ctrl+C (attach is PID 1, Ctrl+C stops the server). Prefer `docker exec` commands where possible.
- **Playerbots uses the OLD prefix `AiPlayerbot.`** (commit `8d9f6aa`, 2026-08-14). Upstream renamed everything to `Playerbots.` in October 2026. Current upstream examples silently do not apply here.
- **Core is from 2026-08-14** (`efe123f`). Online source is newer. Read `src/`.
- **`server set motd` writes the DB but not the in-memory cache** on this build. Needs `reload motd` (console) or a restart.
- **Bots are not "players"** for core counters, bypass character/session limits, and create arena teams directly. Do not assume a level or purchase gate applies to bots.
- **Bot recycling leaves orphan rows** (56k+ measured). No cleanup DELETEs without a verified backup and Max's go.
- **Single-thread bound.** One worldserver thread pinned at ~1 core. Baseline tick: median ~11 ms, p95 52 to 59 ms with 500 bots. Measure against it after bot or performance changes.
- **Max must not paste command output back into a shell.** Give commands separately from expected output.

## Updates (core and modules)

To evaluate an update, follow `docs/UPDATE-EVALUATION.md`: run `scripts/evaluate-update.sh`, then do the manual assessment. Never apply an update; Max decides and runs it. A first playerbots report already exists in `docs/update-reports/`.

## Docs

`docs/` holds copies of the claude.ai project docs. The project copy is authoritative. When a fact changes, say which doc needs updating; Max brings it back to the project.
