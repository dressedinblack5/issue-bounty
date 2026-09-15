#!/usr/bin/env bash
# watch-holds.sh — poll assigned/Hold issues for assignment/PR changes
# Usage: ./scripts/watch-holds.sh [--json] [--notify]
# Stores baseline in reports/watch-state.json, diffs on next run.
set -euo pipefail
REPO_ROOT="$(cd "$(dirname "$0")/.." && pwd)"
STATE_FILE="$REPO_ROOT/reports/watch-state.json"
mkdir -p "$(dirname "$STATE_FILE")"

# Issues to watch: "owner/repo#number"
WATCH_LIST=(
  "tenstorrent/tt-metal#51655"  # $1k medium — kinginu (PR #53639 OPEN)
  "tenstorrent/tt-metal#54551"  # $1k medium — kanapitsas
  "tenstorrent/tt-metal#54016"  # $35k hard — jasondavies
  "tenstorrent/tt-metal#52909"  # $5k hard — kinginu
  "tenstorrent/tt-metal#55105"  # $1.5k medium — singhharsh1708
  "tenstorrent/tt-metal#56277"  # jasondavies 18c
  "tenstorrent/tt-metal#56290"  # singhharsh1708 10 PRs
  "Expensify/App#96139"         # Hold daily Payment — consider but locked
  "coollabsio/coolify#6894"     # Hold Feature — consider but locked
)

fetch_issue() {
  local spec="$1"
  local owner_repo="${spec%%#*}"
  local num="${spec##*#}"
  local owner="${owner_repo%%/*}"
  local repo="${owner_repo##*/}"
  gh api "repos/$owner/$repo/issues/$num" \
    --jq '{
      spec: "'"$spec"'",
      number: .number,
      state: .state,
      assignee: (.assignee.login // null),
      assignees: ([.assignees[].login]),
      labels: ([.labels[].name]),
      updated_at: .updated_at,
      comments: .comments
    }' 2>/dev/null || echo "{\"spec\":\"$spec\",\"error\":\"fetch failed\"}"
}

fetch_pr() {
  local spec="$1" # owner/repo#number is issue, PR is separate
  local owner_repo="${spec%%#*}"
  local num="${spec##*#}"
  local owner="${owner_repo%%/*}"
  local repo="${owner_repo##*/}"
  gh api "repos/$owner/$repo/pulls/$num" \
    --jq '{number:.number, state:.state, merged:.merged, mergeable:.mergeable}' 2>/dev/null || echo '{"error":"no pr"}'
}

if [ "${1:-}" = "--help" ] || [ "${1:-}" = "-h" ]; then
  echo "Usage: $0 [--json] [--check]"
  echo "  --json   output raw JSON"
  echo "  --check  diff against $STATE_FILE and report changes"
  exit 0
fi

# Collect current snapshot
TMP="$(mktemp)"
echo "{" > "$TMP"
echo "  \"checked_at\": \"$(date -u +%Y-%m-%dT%H:%M:%SZ)\"," >> "$TMP"
echo "  \"issues\": [" >> "$TMP"
first=1
for spec in "${WATCH_LIST[@]}"; do
  data="$(fetch_issue "$spec")"
  if [ $first -eq 1 ]; then first=0; else echo "," >> "$TMP"; fi
  echo -n "    $data" >> "$TMP"
done
echo "" >> "$TMP"
echo "  ]," >> "$TMP"
# Also check the one PR we care about
pr53639="$(fetch_pr "tenstorrent/tt-metal#53639")"
echo "  \"prs\": { \"tt-metal#53639\": $pr53639 }" >> "$TMP"
echo "}" >> "$TMP"

if [ "${1:-}" = "--json" ]; then
  cat "$TMP"
  rm "$TMP"
  exit 0
fi

if [ "${1:-}" = "--check" ] && [ -f "$STATE_FILE" ]; then
  echo "=== WATCH-HOLDS diff vs $STATE_FILE ==="
  echo "Previous: $(jq -r .checked_at "$STATE_FILE" 2>/dev/null || echo unknown)"
  echo "Current:  $(jq -r .checked_at "$TMP")"
  echo ""
  # Compare assignees and labels per issue
  python3 - "$STATE_FILE" "$TMP" <<'PY'
import json, sys
with open(sys.argv[1]) as f: prev = json.load(f)
with open(sys.argv[2]) as f: cur = json.load(f)
prev_map = {x["spec"]: x for x in prev.get("issues", [])}
cur_map = {x["spec"]: x for x in cur.get("issues", [])}
changes = []
for spec, c in cur_map.items():
    p = prev_map.get(spec, {})
    if p.get("assignee") != c.get("assignee"):
        changes.append(f"  🔓 {spec}: assignee {p.get('assignee')} -> {c.get('assignee')}")
        if c.get("assignee") is None:
            changes.append(f"     ^ UNASSIGNED — now claimable!")
    pl, cl = set(p.get("labels",[])), set(c.get("labels",[]))
    if pl != cl:
        added, removed = cl-pl, pl-cl
        if added: changes.append(f"  🏷️  {spec}: +{sorted(added)}")
        if removed:
            changes.append(f"  🏷️  {spec}: -{sorted(removed)}")
            if "Hold" in removed or "hold" in {x.lower() for x in removed}:
                changes.append(f"     ^ Hold REMOVED — now actionable!")
    if p.get("state") != c.get("state"):
        changes.append(f"  📌 {spec}: state {p.get('state')} -> {c.get('state')}")
# PR changes
pp, cp = prev.get("prs",{}), cur.get("prs",{})
for k in set(list(pp.keys())+list(cp.keys())):
    if pp.get(k) != cp.get(k):
        changes.append(f"  🔀 PR {k}: {pp.get(k)} -> {cp.get(k)}")
        if cp.get(k,{}).get("merged"):
            changes.append("     ^ PR MERGED — bounty likely close to payout, issue may close")
        if cp.get(k,{}).get("state")=="closed" and not cp.get(k,{}).get("merged"):
            changes.append("     ^ PR CLOSED unmerged — assignee attempt failed, watch for unassign")

if not changes:
    print("No assignment/label/state changes since last check.")
else:
    print("\n".join(changes))
    print("\n⚡ Action: re-run scan (npm run scan) if anything unblocked.")
PY
  # update state
  cp "$TMP" "$STATE_FILE"
  rm "$TMP"
else
  # first run or plain run: save state and print table
  cp "$TMP" "$STATE_FILE"
  rm "$TMP"
  echo "Snapshot saved to $STATE_FILE"
  echo ""
  jq -r '.issues[] | "\(.spec)  assignee=\(.assignee // "NONE")  state=\(.state)  labels=\(.labels|join(","))"' "$STATE_FILE" 2>/dev/null || cat "$STATE_FILE"
  echo ""
  jq -r '.prs | to_entries[] | "PR \(.key): \(.value.state) merged=\(.value.merged) mergeable=\(.value.mergeable)"' "$STATE_FILE" 2>/dev/null || true
  echo ""
  echo "Re-run with --check to diff next time. Add to cron or CI for auto-polling."
fi
