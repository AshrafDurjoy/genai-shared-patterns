#!/bin/bash
# AI Coding Config Installer
# Installs shared skills, steering, and config into your AI tool's config directory
# Usage: ./install.sh [--symlink|--copy] [--target DIR]
#
# Supports: Kiro (~/.kiro), Claude Code (~/.claude), Cursor (~/.cursor), or custom path
# Default: auto-detects based on what's installed, or uses --target

set -e

SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
MODE="${1:---symlink}"
TARGET_DIR=""

# Parse args
for arg in "$@"; do
  case "$arg" in
    --symlink|--copy) MODE="$arg" ;;
    --target=*) TARGET_DIR="${arg#--target=}" ;;
  esac
done

# Auto-detect config dir if not specified
if [ -z "$TARGET_DIR" ]; then
  if [ -d "$HOME/.kiro" ]; then
    TARGET_DIR="$HOME/.kiro"
  elif [ -d "$HOME/.claude" ]; then
    TARGET_DIR="$HOME/.claude"
  elif [ -d "$HOME/.cursor" ]; then
    TARGET_DIR="$HOME/.cursor"
  else
    echo "No AI tool config directory detected."
    echo "Use: ./install.sh --target=~/.your-tool"
    echo ""
    echo "Common locations:"
    echo "  ~/.kiro     (Kiro CLI)"
    echo "  ~/.claude   (Claude Code)"
    echo "  ~/.cursor   (Cursor)"
    exit 1
  fi
fi

mkdir -p "$TARGET_DIR/skills" "$TARGET_DIR/steering" "$TARGET_DIR/scripts"

install_dir() {
  local src="$1" dest="$2"
  if [ "$MODE" = "--symlink" ]; then
    for item in "$src"/*; do
      [ -e "$item" ] || continue
      local name=$(basename "$item")
      rm -rf "$dest/$name"
      ln -sf "$item" "$dest/$name"
      echo "  linked: $name"
    done
  else
    cp -R "$src"/* "$dest"/
    echo "  copied all from $(basename "$src")"
  fi
}

echo "Installing AI coding standards ($MODE) to $TARGET_DIR"
echo ""
echo "Skills:"
install_dir "$SCRIPT_DIR/skills" "$TARGET_DIR/skills"
echo ""
echo "Steering:"
install_dir "$SCRIPT_DIR/steering" "$TARGET_DIR/steering"
echo ""
echo "Scripts:"
install_dir "$SCRIPT_DIR/scripts" "$TARGET_DIR/scripts"
echo ""

# Tool-specific extras (only if target matches)
if [ -d "$SCRIPT_DIR/agents" ] && echo "$TARGET_DIR" | grep -q "kiro"; then
  mkdir -p "$TARGET_DIR/agents"
  echo "Agents (Kiro-specific):"
  install_dir "$SCRIPT_DIR/agents" "$TARGET_DIR/agents"
  echo ""
fi

if [ -d "$SCRIPT_DIR/powers" ] && echo "$TARGET_DIR" | grep -q "kiro"; then
  mkdir -p "$TARGET_DIR/powers/repos"
  echo "Powers (Kiro-specific):"
  install_dir "$SCRIPT_DIR/powers" "$TARGET_DIR/powers/repos"
  echo ""
fi

# Settings: copy (not symlink) so users can add their own secrets
if [ -f "$SCRIPT_DIR/settings/mcp.json" ] && [ ! -f "$TARGET_DIR/settings/mcp.json" ]; then
  mkdir -p "$TARGET_DIR/settings"
  cp "$SCRIPT_DIR/settings/mcp.json" "$TARGET_DIR/settings/mcp.json"
  echo "Settings:"
  echo "  copied: mcp.json (template - edit to add your API keys)"
elif [ -f "$TARGET_DIR/settings/mcp.json" ]; then
  echo "Settings:"
  echo "  skipped: mcp.json already exists (won't overwrite your config)"
fi
echo ""
echo "Done! Restart your AI tool to pick up changes."
echo ""
echo "NEXT STEPS:"
echo "  1. Replace {{CONFIG_DIR}} in steering files with: $TARGET_DIR"
echo "  2. Replace {{WORKSPACE}} with your repos directory"
echo "  3. Replace {{ORG}} with your GitHub org name"
echo "  4. Edit settings/mcp.json if copied (add API keys)"
