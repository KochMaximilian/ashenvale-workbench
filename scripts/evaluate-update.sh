#!/usr/bin/env bash
# Compares a pinned repo (scripts/pins.txt) against a newer upstream ref and writes a report.
# Usage: bash scripts/evaluate-update.sh TARGET [REF]
#   TARGET  first column of pins.txt, e.g. core or modules/mod-playerbots
#   REF     branch, tag or SHA to compare against (default: upstream HEAD)
# Read-only against GitHub. Never pushes. Report goes to docs/update-reports/.
set -euo pipefail

if [[ $# -lt 1 || $# -gt 2 ]]; then
    echo "Usage: bash scripts/evaluate-update.sh TARGET [REF]" >&2
    exit 2
fi
target="$1"
requested_ref="${2:-HEAD}"

repo_root="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
pins_file="$repo_root/scripts/pins.txt"

pin_line="$(awk -v t="$target" '$1 == t && $1 !~ /^#/ {print; exit}' "$pins_file")"
if [[ -z "$pin_line" ]]; then
    echo "ERROR: no pin for '$target' in $pins_file" >&2
    exit 1
fi
read -r _ clone_url pinned_sha <<< "$pin_line"

new_sha="$(git ls-remote "$clone_url" "$requested_ref" | awk 'NR==1 {print $1}')"
if [[ -z "$new_sha" && "$requested_ref" =~ ^[0-9a-f]{40}$ ]]; then
    new_sha="$requested_ref"
fi
if [[ -z "$new_sha" ]]; then
    echo "ERROR: could not resolve '$requested_ref' on $clone_url" >&2
    exit 1
fi
if [[ "$new_sha" == "$pinned_sha" ]]; then
    echo "Already at upstream $requested_ref (${pinned_sha:0:10}). Nothing to evaluate."
    exit 0
fi

work_dir="$repo_root/src-update/${target//\//_}"
rm -rf "$work_dir"
mkdir -p "$work_dir"
git -C "$work_dir" init -q

echo "fetch pinned ${pinned_sha:0:10}"
GIT_LFS_SKIP_SMUDGE=1 git -C "$work_dir" fetch -q --depth 1 "$clone_url" "$pinned_sha"
pinned_date="$(git -C "$work_dir" log -1 --format=%cI "$pinned_sha")"

# History back to the pin date, so the commit log between the two is available.
echo "fetch new ${new_sha:0:10} with history since $pinned_date"
GIT_LFS_SKIP_SMUDGE=1 git -C "$work_dir" fetch -q --shallow-since="$pinned_date" "$clone_url" "$new_sha"
new_date="$(git -C "$work_dir" log -1 --format=%cI "$new_sha")"

report_dir="$repo_root/docs/update-reports"
mkdir -p "$report_dir"
report="$report_dir/$(date +%F)-${target//\//_}.md"

key_list() {
    # Option keys from every .conf.dist in a tree, as "file<TAB>key"
    git -C "$work_dir" ls-tree -r --name-only "$1" | grep -E '\.conf\.dist$' | while read -r dist_file; do
        git -C "$work_dir" show "$1:$dist_file" | grep -oE '^[A-Za-z][A-Za-z0-9_.]*[[:space:]]*=' \
            | sed -E 's/[[:space:]]*=$//' | sed "s|^|$(basename "$dist_file")\t|"
    done | sort -u
}

{
    echo "# Update evaluation: $target"
    echo
    echo "- Upstream: $clone_url"
    echo "- Pinned (running on ashenvale): \`$pinned_sha\` ($pinned_date)"
    echo "- Candidate ($requested_ref): \`$new_sha\` ($new_date)"
    echo "- Generated: $(date -u +%FT%TZ) by scripts/evaluate-update.sh"
    echo
    echo "## Commits between pin and candidate"
    echo
    commit_count="$(git -C "$work_dir" rev-list --count "$pinned_sha..$new_sha" 2>/dev/null || echo unknown)"
    echo "Count: $commit_count"
    echo
    echo '```'
    git -C "$work_dir" log --format='%h %cs %s' --max-count=300 "$pinned_sha..$new_sha" 2>/dev/null || echo "(log unavailable)"
    echo '```'
    echo
    echo "## Commits mentioning breaking, rename, remove, deprecate, config, sql"
    echo
    echo '```'
    git -C "$work_dir" log --format='%h %cs %s' -i -E \
        --grep='breaking|rename|remov|deprecat|config|\.conf|sql|migrat' "$pinned_sha..$new_sha" 2>/dev/null || true
    echo '```'
    echo
    echo "## Config keys (.conf.dist)"
    echo
    old_keys="$(mktemp)"; new_keys="$(mktemp)"
    key_list "$pinned_sha" > "$old_keys"
    key_list "$new_sha" > "$new_keys"
    echo "Keys pinned: $(wc -l < "$old_keys"), candidate: $(wc -l < "$new_keys")"
    echo
    echo "Raw: removed $(comm -23 "$old_keys" "$new_keys" | wc -l), added $(comm -13 "$old_keys" "$new_keys" | wc -l)"
    echo
    # Upstream renamed AiPlayerbot.* / AIPlayerbot.* to Playerbots.* in October 2026.
    # Normalising both sides separates that pure rename from real removals and additions.
    normalize() { sed -E 's/\t(AiPlayerbot|AIPlayerbot)\./\tPlayerbots./' "$1" | sort -u; }
    old_normalized="$(mktemp)"; new_normalized="$(mktemp)"
    normalize "$old_keys" > "$old_normalized"
    normalize "$new_keys" > "$new_normalized"
    renamed_count="$(grep -cE $'\t(AiPlayerbot|AIPlayerbot)\\.' "$old_keys" || true)"
    echo "Keys affected only by the AiPlayerbot to Playerbots prefix rename: $renamed_count"
    echo "Every one of these must be renamed in the mounted conf, or it is silently ignored."
    echo
    echo "### Really removed (after the rename is factored out): $(comm -23 "$old_normalized" "$new_normalized" | wc -l)"
    echo '```'
    comm -23 "$old_normalized" "$new_normalized" | sed -n '1,400p'
    echo '```'
    echo "### Really added (after the rename is factored out): $(comm -13 "$old_normalized" "$new_normalized" | wc -l)"
    echo '```'
    comm -13 "$old_normalized" "$new_normalized" | sed -n '1,400p'
    echo '```'
    echo
    echo "### Removed keys that ashenvale's config snapshot actually sets"
    echo
    if [[ -d "$repo_root/server-config" ]] && find "$repo_root/server-config" -name '*.conf' -o -name '*.yml' | grep -q .; then
        server_keys="$(mktemp)"
        find "$repo_root/server-config" \( -name '*.conf' -o -name '*.yml' \) -print0 \
            | xargs -0 grep -hoE '^[[:space:]]*[A-Za-z][A-Za-z0-9_.]*[[:space:]]*=' \
            | sed -E 's/^[[:space:]]*//; s/[[:space:]]*=$//; s/^(AiPlayerbot|AIPlayerbot)\./Playerbots./' | sort -u > "$server_keys"
        used_removed="$(comm -23 "$old_normalized" "$new_normalized" | cut -f2 | sort -u | comm -12 - "$server_keys")"
        if [[ -n "$used_removed" ]]; then
            echo "These are set on the server and disappear in the candidate. Decide what replaces each:"
            echo '```'
            echo "$used_removed"
            echo '```'
        else
            echo "None of the removed keys appear in server-config/ (env vars in docker-compose.override.yml use a different naming, check those by hand)."
        fi
        rm -f "$server_keys"
    else
        echo "server-config/ is empty, cross-check skipped. Copy the confs in (SETUP.md step 3) and rerun."
    fi
    rm -f "$old_keys" "$new_keys" "$old_normalized" "$new_normalized"
    echo
    echo "## Database files added (A) or modified (M). Added update files are one-way migrations; whether a modified base file is re-applied to an existing DB is not verified"
    echo
    echo '```'
    git -C "$work_dir" diff --name-status --diff-filter=AM "$pinned_sha" "$new_sha" -- '*.sql' | sed -n '1,400p'
    echo '```'
    echo
    echo "## Changed files, summary"
    echo
    echo '```'
    git -C "$work_dir" diff --stat=120 "$pinned_sha" "$new_sha" | tail -1
    echo '```'
    echo
    echo "## Not covered by this script (judge by hand, see docs/UPDATE-EVALUATION.md)"
    echo
    echo "- Whether the other pinned modules still compile against the candidate"
    echo "- Behaviour changes inside code with the same config keys"
    echo "- Whether the server's mounted confs use any removed key"
} > "$report"

# House rule: no em dashes, also not in quoted upstream commit messages.
sed -i 's/\xe2\x80\x94/-/g' "$report"
echo "Report written: $report"
echo "Source of both versions kept in: $work_dir (gitignored)"
