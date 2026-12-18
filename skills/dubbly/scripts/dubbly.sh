#!/usr/bin/env bash
# Find English podcasts, see which languages an episode is dubbed into, and read bilingual transcripts with Dubbly.
#   dubbly.sh search "<show, guest or topic>"
#   dubbly.sh episodes <podcast_id> [title words] [--offset N]
#   dubbly.sh episode <episode_id>
#   dubbly.sh transcript <episode_id> [language] [--offset N]
#   dubbly.sh languages
# No API key needed. Calls the Dubbly MCP server (https://dubbly.ai/api/mcp). Requires curl and python3.
set -euo pipefail
URL="${DUBBLY_MCP_URL:-https://dubbly.ai/api/mcp}"
usage() { sed -n '2,7p' "$0" | sed 's/^# \{0,1\}//' >&2; exit 2; }

cmd="${1:-}"; [[ -n "$cmd" ]] || usage; shift
offset=""; pos=()
while [[ $# -gt 0 ]]; do
  case "$1" in
    --offset) offset="$2"; shift 2 ;;
    -h|--help) usage ;;
    *) pos+=("$1"); shift ;;
  esac
done
p() { [[ ${#pos[@]} -gt $1 ]] && printf '%s' "${pos[$1]}" || true; }

case "$cmd" in
  search) tool=search_podcasts; [[ -n "$(p 0)" ]] || usage ;;
  episodes) tool=list_episodes; [[ -n "$(p 0)" ]] || usage ;;
  episode) tool=get_episode; [[ -n "$(p 0)" ]] || usage ;;
  transcript) tool=get_transcript; [[ -n "$(p 0)" ]] || usage ;;
  languages) tool=list_languages ;;
  *) usage ;;
esac

BODY=$(TOOL="$tool" CMD="$cmd" A0="$(p 0)" A1="$(p 1)" OFFSET="$offset" python3 - <<'PY'
import json, os
cmd, a0, a1, off = os.environ["CMD"], os.environ["A0"], os.environ["A1"], os.environ["OFFSET"]
args = {}
if cmd == "search": args = {"query": a0}
elif cmd == "episodes": args = {"podcast_id": a0, **({"query": a1} if a1 else {})}
elif cmd == "episode": args = {"episode_id": a0}
elif cmd == "transcript": args = {"episode_id": a0, **({"language": a1} if a1 else {})}
if off: args["offset"] = int(off)
print(json.dumps({"jsonrpc": "2.0", "id": 1, "method": "tools/call", "params": {"name": os.environ["TOOL"], "arguments": args}}))
PY
)

curl -fsS "$URL" -H "Content-Type: application/json" -H "Accept: application/json, text/event-stream" -d "$BODY" | python3 -c '
import json, sys
r = json.load(sys.stdin)
if "error" in r: sys.exit("error: " + r["error"]["message"])
res = r["result"]
print("\n".join(c["text"] for c in res["content"] if c["type"] == "text"))
sys.exit(1 if res.get("isError") else 0)'
