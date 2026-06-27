#!/usr/bin/env bash
set -euo pipefail

PROVIDER_ID="nvidia-nim"
BASE_URL="https://integrate.api.nvidia.com/v1"
ENV_VAR="NVIDIA_NIM_API_KEY"
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"

# Resolve config
CONFIG_PATH=""
for c in "$HOME/.config/opencode/opencode.json" "$HOME/opencode.json" "$PWD/opencode.json"; do
  [ -f "$c" ] && { CONFIG_PATH="$c"; break; }
done
[ -z "$CONFIG_PATH" ] && { echo "ERROR: opencode.json not found"; exit 1; }

# API key
API_KEY="${API_KEY:-${NVIDIA_NIM_API_KEY:-}}"
[ -z "$API_KEY" ] && read -r -p "Enter NVIDIA NIM API key (nvapi-...): " API_KEY

# Validate
echo -n "Validating API key... "
curl -sf -o /dev/null -X POST "$BASE_URL/chat/completions" \
  -H "Authorization: Bearer $API_KEY" \
  -H "Content-Type: application/json" \
  -d '{"model":"meta/llama-3.2-1b-instruct","messages":[{"role":"user","content":"hi"}],"max_tokens":5}'
echo "OK"

cp "$CONFIG_PATH" "$CONFIG_PATH.backup"
echo "Backup: $CONFIG_PATH.backup"

node "$SCRIPT_DIR/provider/inject.js" "$CONFIG_PATH" "$SCRIPT_DIR/provider/models.json"
echo ""
echo "=== DONE ==="
echo "Env var: \$$ENV_VAR"
echo "Usage: \"model\": \"$PROVIDER_ID/deepseek-ai/deepseek-v4-pro\""
echo "gentle-ai: bash install-gentle-ai.sh"
