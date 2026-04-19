#!/usr/bin/env bash
# Text-to-speech via Coze API
# Usage: bash tts.sh "<text>" [voice_id] [output_path]

set -euo pipefail

TEXT="${1:?Usage: tts.sh <text> [voice_id] [output_path]}"
VOICE="${2:-}"
OUTPUT_PATH="${3:-./tts_output.mp3}"
API_KEY="${COZE_API_KEY:-}"

# Try reading from TOOLS.md if not in env
if [ -z "$API_KEY" ] && [ -f "${WORKSPACE:-$HOME/.openclaw/workspace}/TOOLS.md" ]; then
  API_KEY=$(grep -A1 'COZE_API_KEY' "${WORKSPACE:-$HOME/.openclaw/workspace}/TOOLS.md" | head -1 | sed 's/.*COZE_API_KEY: *//' | tr -d ' ')
fi

if [ -z "$API_KEY" ]; then
  echo "ERROR: COZE_API_KEY not set" >&2
  exit 1
fi

# Build request body
if [ -n "$VOICE" ]; then
  BODY=$(jq -n --arg input "$TEXT" --arg voice_id "$VOICE" '{
    input: $input,
    voice_id: $voice_id
  }')
else
  BODY=$(jq -n --arg input "$TEXT" '{
    input: $input
  }')
fi

# Call API (returns binary audio)
HTTP_CODE=$(curl -s -w "%{http_code}" -o "$OUTPUT_PATH" \
  -X POST "https://api.coze.cn/v1/audio/speech" \
  -H "Content-Type: application/json" \
  -H "Authorization: Bearer $API_KEY" \
  -d "$BODY")

if [ "$HTTP_CODE" -ne 200 ]; then
  echo "ERROR: API returned HTTP $HTTP_CODE" >&2
  if file "$OUTPUT_PATH" | grep -q "text\|JSON"; then
    cat "$OUTPUT_PATH" >&2
  fi
  exit 1
fi

echo "$OUTPUT_PATH"
