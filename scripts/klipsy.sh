#!/usr/bin/env bash
# Klipsy MCP helper — call any Klipsy tool from any agent/shell.
#
#   export KLIPSY_API_KEY="klp_live_..."
#   scripts/klipsy.sh tools                                  # list tools + schemas
#   scripts/klipsy.sh generate_image '{"prompt":"a red fox"}'
#
# Requires: curl. (jq optional — used to pretty-print if present.)
set -euo pipefail

BASE="${KLIPSY_BASE_URL:-https://app.klipsy.ai}"
ENDPOINT="$BASE/api/mcp"

if [ -z "${KLIPSY_API_KEY:-}" ]; then
  echo "ERROR: set KLIPSY_API_KEY first (get one at $BASE → Account → API keys)." >&2
  exit 1
fi

tool="${1:-}"
if [ -z "$tool" ]; then
  echo "Usage: klipsy.sh <tool|tools> ['<json-args>']" >&2
  exit 1
fi

if [ "$tool" = "tools" ] || [ "$tool" = "list" ]; then
  body='{"jsonrpc":"2.0","id":1,"method":"tools/list"}'
else
  args="${2:-{}}"
  # Build a tools/call request. args must be valid JSON.
  body=$(printf '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"%s","arguments":%s}}' "$tool" "$args")
fi

resp=$(curl -sS -X POST "$ENDPOINT" \
  -H "Authorization: Bearer $KLIPSY_API_KEY" \
  -H "Content-Type: application/json" \
  -H "Accept: application/json" \
  -d "$body")

if command -v jq >/dev/null 2>&1; then
  echo "$resp" | jq .
else
  echo "$resp"
fi
