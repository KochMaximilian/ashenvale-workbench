# Setup: Claude Code on the web for ashenvale

## How it works

- A **private GitHub repo** (`ashenvale-workbench`) holds your rules (`CLAUDE.md`), permissions (`.claude/settings.json`), docs, and copies of your server configs. No AzerothCore source, no secrets.
- Each cloud session runs `scripts/fetch-source.sh`, which clones the **exact commits your server runs** from the public upstream repos into `src/` (gitignored, about 1.3 GB, a few minutes). Tested 2026-11-26: core `efe123f` and mod-playerbots `8d9f6aa` fetch cleanly and match your server (same commit date, same 881 `AiPlayerbot.` keys, same MOTD code lines).
- The session **cannot reach ashenvale** (your LAN is not reachable from Anthropic's cloud). It writes commands, you run them, you paste output back.
- **It could push** to the repo through GitHub. `.claude/settings.json` denies push; per the docs that is not a hard boundary, so never approve a push prompt.

## Steps

### 1. Collect the exact source pins (on ashenvale)

```bash
cd ~/azerothcore-wotlk && echo "core $(git remote get-url origin) $(git rev-parse HEAD)" && for d in modules/*/; do [ -d "$d.git" ] && echo "${d%/} $(git -C "$d" remote get-url origin) $(git -C "$d" rev-parse HEAD)"; done; git status --short | head -20
```

Prints one line per repo: folder, clone URL, commit. Then the first 20 locally changed files in the core tree, if any. **If it worked:** a `core ...` line, one `modules/...` line per module, then either nothing or a short list of changed files. **Paste it to me.** I turn it into `scripts/pins.txt`. If local changes show up (beyond your conf folders), we export them as a patch so the cloud copy matches.

### 2. Secret check on the configs (on ashenvale)

```bash
cd ~/azerothcore-wotlk && grep -lFf <(grep '^DOCKER_DB_ROOT_PASSWORD=' .env | cut -d= -f2-) docker-compose.override.yml core-conf/worldserver.conf module-conf/*.conf ahbot-conf/mod_ahbot.conf
```

Lists which of the files we want to upload contain your DB root password, without printing it. `grep -f` reads the pattern from a file descriptor, so the password never appears in the command line or `ps` (homelab-standards section 10). **Expected: no output.** **If it lists a file:** do NOT upload that file; tell me and we redact it. **If it errors on `.env`:** the variable name differs, stop and tell me.

### 3. Build the repo folder (on WSL)

Unpack the bundle, then copy the configs in (read-only on the server):

```bash
cd ~/ashenvale-workbench && mkdir -p server-config/core-conf server-config/module-conf server-config/ahbot-conf
scp ashenvale:azerothcore-wotlk/docker-compose.override.yml server-config/
scp ashenvale:azerothcore-wotlk/core-conf/worldserver.conf server-config/core-conf/
scp 'ashenvale:azerothcore-wotlk/module-conf/*.conf' server-config/module-conf/
scp ashenvale:azerothcore-wotlk/ahbot-conf/mod_ahbot.conf server-config/ahbot-conf/
```

Skip any file step 2 flagged. **If it worked:** `ls -R server-config` shows the files. Then fill in the date in `server-config/SNAPSHOT.md`, and put the pins from step 1 into `scripts/pins.txt` (or let me do it).

### 4. Create the private repo and push (you, by hand)

On github.com: New repository, name `ashenvale-workbench`, **Private**, no README. Then on WSL:

```bash
cd ~/ashenvale-workbench && git init -b main && git add . && git status --short
```

**Check the list before committing:** no `.env`, no `src/`, only the files you expect. Then commit and push yourself.

Optional backstop: a branch protection rule on `main` that blocks direct pushes, if your GitHub plan offers it for private repos (not verified).

### 5. Start a cloud session

1. Open https://claude.ai/code and connect GitHub if asked, giving access to `ashenvale-workbench`.
2. Pick the repo. The **Default** environment (Trusted network) is enough: it reaches GitHub, nothing else.
3. First prompt:

```
Follow CLAUDE.md: run scripts/fetch-source.sh, then read
docs/OPEN-INVESTIGATIONS.md. Work on investigation 1 (login message).
Read the source in src/ first, then give me read-only commands to run on
ashenvale one at a time, each with what it does and what success and
failure look like. I will paste the output back.
```

## Keeping it current

- Config changed on the server: repeat step 3 for that file, update `SNAPSHOT.md`, commit, push.
- Core or module updated (for example the playerbots update): update `scripts/pins.txt`.
- Facts that change go back into the claude.ai project docs, which stay authoritative over `docs/`.
