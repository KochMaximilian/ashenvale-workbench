#!/usr/bin/env bash
# Clones the exact commits listed in scripts/pins.txt into src/, read-only reference copies.
set -euo pipefail

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
pins_file="$repo_root/scripts/pins.txt"
source_root="$repo_root/src"

if [[ ! -f "$pins_file" ]]; then
    echo "ERROR: $pins_file not found" >&2
    exit 1
fi

mkdir -p "$source_root"
failures=0

while read -r target_dir clone_url commit_sha extra; do
    [[ -z "${target_dir:-}" || "$target_dir" == \#* ]] && continue

    if [[ -z "${clone_url:-}" || -z "${commit_sha:-}" || -n "${extra:-}" ]]; then
        echo "ERROR: malformed pin line for '$target_dir'" >&2
        failures=$((failures + 1))
        continue
    fi
    if [[ ! "$commit_sha" =~ ^[0-9a-f]{40}$ ]]; then
        echo "ERROR: '$target_dir' commit is not a full 40-char SHA: $commit_sha" >&2
        failures=$((failures + 1))
        continue
    fi

    destination="$source_root/$target_dir"
    if [[ -d "$destination/.git" ]]; then
        current_sha="$(git -C "$destination" rev-parse HEAD 2>/dev/null || true)"
        if [[ "$current_sha" == "$commit_sha" ]]; then
            echo "ok    $target_dir already at ${commit_sha:0:10}"
            continue
        fi
        echo "ERROR: $destination exists at ${current_sha:0:10}, expected ${commit_sha:0:10}. Remove it and rerun." >&2
        failures=$((failures + 1))
        continue
    fi

    echo "fetch $target_dir @ ${commit_sha:0:10} from $clone_url"
    mkdir -p "$destination"
    git -C "$destination" init -q
    # Fetch by SHA, depth 1: only the one snapshot we need, not the full history.
    if ! GIT_LFS_SKIP_SMUDGE=1 git -C "$destination" fetch -q --depth 1 "$clone_url" "$commit_sha"; then
        echo "ERROR: fetch failed for $target_dir ($clone_url $commit_sha)" >&2
        failures=$((failures + 1))
        continue
    fi
    git -C "$destination" checkout -q FETCH_HEAD
    echo "ok    $target_dir at $(git -C "$destination" rev-parse --short HEAD)"
done < "$pins_file"

if (( failures > 0 )); then
    echo "DONE with $failures failure(s). Source in src/ is INCOMPLETE, do not trust it until fixed." >&2
    exit 1
fi
echo "DONE, all pins fetched into src/"
