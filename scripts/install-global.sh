#!/usr/bin/env bash
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGIN_DIR="$HOME/.cursor/plugins/local/agent-home"
HOME_RULES_DIR="$HOME/.cursor/rules"

ln -sfn "$REPO/skills" "$HOME/.cursor/skills"

mkdir -p "$HOME_RULES_DIR"
rm -f "$HOME_RULES_DIR"/*.mdc
cp "$REPO"/rules/*.mdc "$HOME_RULES_DIR/"

mkdir -p "$PLUGIN_DIR/.cursor-plugin" "$PLUGIN_DIR/rules"
cp "$REPO/scripts/plugin/.cursor-plugin/plugin.json" "$PLUGIN_DIR/.cursor-plugin/plugin.json"
rm -f "$PLUGIN_DIR"/rules/*.mdc
cp "$REPO"/rules/*.mdc "$PLUGIN_DIR/rules/"

echo "skills  -> $HOME/.cursor/skills ($(ls "$REPO"/skills | wc -l) skills)"
echo "rules   -> $HOME_RULES_DIR ($(ls "$REPO"/rules | wc -l) rules)"
echo "plugin  -> $PLUGIN_DIR/rules ($(ls "$REPO"/rules | wc -l) rules)"
echo "Reload the Cursor window to pick up rule changes."
