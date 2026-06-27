#!/usr/bin/env bash
set -euo pipefail

CONFIG_PATH="${CONFIG_PATH:-$HOME/.config/opencode/opencode.json}"
[ ! -f "$CONFIG_PATH" ] && { echo "ERROR: $CONFIG_PATH not found"; exit 1; }

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
cp "$CONFIG_PATH" "$CONFIG_PATH.gentle-ai-backup"
node "$SCRIPT_DIR/provider/inject-gentle-ai.js" "$CONFIG_PATH" "$SCRIPT_DIR/provider/assignments.json" "nvidia-nim"
echo "Backup: $CONFIG_PATH.gentle-ai-backup"
