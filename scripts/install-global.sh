#!/usr/bin/env bash
# Install this repo's skills and rules for every project on this machine.
# Idempotent: re-run after adding a rule or skill.
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
PLUGIN_DIR="$HOME/.cursor/plugins/local/agent-home"

# Skills are read from ~/.cursor/skills directly, so a symlink keeps the repo
# authoritative and needs no re-install when a skill is added or edited.
ln -sfn "$REPO/skills" "$HOME/.cursor/skills"

# Rules have no global path the editor reads: ~/.cursor/rules is worker-only and
# symlinks inside plugins/local are skipped unless they resolve inside it. Only a
# copied tree under a local plugin loads, so the rules are materialised here.
mkdir -p "$PLUGIN_DIR/.cursor-plugin" "$PLUGIN_DIR/rules"
cp "$REPO/scripts/plugin/.cursor-plugin/plugin.json" "$PLUGIN_DIR/.cursor-plugin/plugin.json"
rm -f "$PLUGIN_DIR"/rules/*.mdc
cp "$REPO"/rules/*.mdc "$PLUGIN_DIR/rules/"

echo "skills  -> $HOME/.cursor/skills ($(ls "$REPO"/skills | wc -l) skills)"
echo "rules   -> $PLUGIN_DIR/rules ($(ls "$PLUGIN_DIR"/rules | wc -l) rules)"
echo "Reload the Cursor window to pick up rule changes."
