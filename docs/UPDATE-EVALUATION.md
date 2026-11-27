# Evaluating a core or module update

Goal: before anything changes on ashenvale, answer "what does this update change, what breaks, and can we roll back". Evidence first, decision by Max.

## 1. Generate the report (cloud session, read-only)

```
bash scripts/evaluate-update.sh core
bash scripts/evaluate-update.sh modules/mod-playerbots
bash scripts/evaluate-update.sh modules/OTHER-MODULE
```

Optional second argument: a branch, tag or SHA instead of upstream HEAD. Reports land in `docs/update-reports/`. Both source versions stay in `src-update/` (gitignored) for reading.

Each report gives: commit list, commits mentioning breaking/rename/remove/config/sql, config keys added and removed (with the AiPlayerbot to Playerbots rename factored out), removed keys that `server-config/` actually sets, new SQL migration files, diff size.

## 2. Judge what the script cannot

Work through these for every report, write findings into the report under a `## Assessment` heading:

1. **Core and modules must move together.** mod-playerbots requires the Playerbot core branch. A new playerbots usually needs a new core. Check the playerbots README and recent commits for a required core version.
2. **Every other module against the new core.** individual-progression, mod-ah-bot-plus, mod-dungeon-clear, plus any planned module (mod-rndbot-buffs, mod-llm-chatter). For each: does its latest commit claim compatibility, did core hooks it uses change (grep the hook names in both `src-update` trees)?
3. **Config migration.** List every key in `server-config/` that is renamed or removed, and what replaces it. For playerbots after October 2026: every `AiPlayerbot.` key needs renaming, a conf with old keys is ignored entirely.
4. **Database migrations are one-way.** New `*.sql` update files change the schema or data. Rollback means restoring a DB backup, not reverting code.
5. **Behaviour changes with the same keys.** Read commits touching areas ashenvale relies on: level brackets, random bot login, RPG/travel, individual-progression hooks, auction house.
6. **Vanilla lock.** Anything that could unlock post-vanilla content, races, classes, or change progression gates.

## 3. Recommendation format

End the assessment with one of:
- **Go:** safe, list the exact steps.
- **Go with conditions:** what must happen first (renames, backups, module bumps).
- **No go:** what blocks it, and what would unblock it.

Plus the **rollback plan**: what to restore and how, and how long it takes.

## 4. If Max decides to update (on ashenvale, by Max, never by Claude)

Minimum safety net, in this order:
1. Proxmox snapshot of VM 200 (reverts disk and VM config).
2. Logical DB dump of all four databases (portable, restorable on its own).
3. Restore drill on the dump at least once before relying on it (homelab-standards section 6: a backup never restored is not a backup).
4. Rename/migrate configs in the mounted files, diffed against the report.
5. Rebuild, start, verify against the baseline (tick median ~11 ms, p95 52 to 59 ms, `max(level)=60`, module load lines, vanilla checks from `session-start.md`).
6. Record the result in the claude.ai project docs.

## Not covered

- **Compiling the new version.** Not attempted in the cloud yet; a full AzerothCore build needs CMake, Boost, MySQL dev libraries and a long compile. Not verified whether a cloud session can do it in reasonable time. Until it is, "compiles" is proven only on the server.
