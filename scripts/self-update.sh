#!/bin/bash
# Self-Update Script
# Checks config health, validates JSON, and reports status
# Run via cron: 0 9 * * 1 {{CONFIG_DIR}}/scripts/self-update.sh

set -euo pipefail

# Auto-detect config directory
CONFIG_DIR=""
for dir in "$HOME/.kiro" "$HOME/.claude" "$HOME/.cursor"; do
  if [ -d "$dir" ]; then
    CONFIG_DIR="$dir"
    break
  fi
done

if [ -z "$CONFIG_DIR" ]; then
  echo "No AI tool config directory found."
  exit 1
fi

LOG_FILE="$CONFIG_DIR/scripts/update.log"
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

log() { echo "[$TIMESTAMP] $1" >> "$LOG_FILE"; }

log "=== Self-update check started ==="
log "Config dir: $CONFIG_DIR"

# 1. Check MCP server health
if [ -f "$CONFIG_DIR/settings/mcp.json" ]; then
    MCP_COUNT=$(grep -c '"command"' "$CONFIG_DIR/settings/mcp.json" 2>/dev/null || echo "0")
    log "MCP servers configured: $MCP_COUNT"
fi

# 2. Verify agent configs are valid JSON (if present)
AGENT_ERRORS=0
if [ -d "$CONFIG_DIR/agents" ]; then
  for agent_file in "$CONFIG_DIR/agents"/*.json; do
      if [ -f "$agent_file" ]; then
          if ! python3 -c "import json; json.load(open('$agent_file'))" 2>/dev/null; then
              log "  WARNING: Invalid JSON: $agent_file"
              AGENT_ERRORS=$((AGENT_ERRORS + 1))
          fi
      fi
  done
  log "Agent configs checked. Errors: $AGENT_ERRORS"
fi

# 3. Count installed skills
SKILLS_COUNT=$(find "$CONFIG_DIR/skills" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ')
log "Skills installed: $SKILLS_COUNT"

# 4. Check steering files exist
STEERING_COUNT=$(find "$CONFIG_DIR/steering" -name "*.md" 2>/dev/null | wc -l | tr -d ' ')
log "Steering files: $STEERING_COUNT"

# 5. Generate summary
SUMMARY="${SKILLS_COUNT} skills | ${MCP_COUNT:-0} MCP servers | ${STEERING_COUNT} steering files | ${AGENT_ERRORS} config errors"
log "Summary: $SUMMARY"
log "=== Self-update check complete ==="

# Output summary (visible if run manually)
echo "$SUMMARY"
