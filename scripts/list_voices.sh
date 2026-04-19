#!/usr/bin/env bash
# List available TTS voices via Coze API
# Usage: bash list_voices.sh

set -euo pipefail

API_KEY="${COZE_API_KEY:-}"

if [ -z "$API_KEY" ] && [ -f "${WORKSPACE:-$HOME/.openclaw/workspace}/TOOLS.md" ]; then
  API_KEY=$(grep -A1 'COZE_API_KEY' "${WORKSPACE:-$HOME/.openclaw/workspace}/TOOLS.md" | head -1 | sed 's/.*COZE_API_KEY: *//' | tr -d ' ')
fi

if [ -z "$API_KEY" ]; then
  echo "ERROR: COZE_API_KEY not set" >&2
  exit 1
fi

curl -s "https://api.coze.cn/v1/audio/voices" \
  -H "Authorization: Bearer $API_KEY" | jq .
