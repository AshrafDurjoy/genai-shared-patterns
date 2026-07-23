#!/bin/bash
# Kiro Self-Evolution Script (Enterprise/Identity Center version)
# 
# Since Enterprise Kiro uses IAM Identity Center (SSO), headless API key mode
# isn't available. Instead, this script:
#   1. Runs research via curl/web scraping (no Kiro auth needed)
#   2. Generates findings report
#   3. Stages proposed changes for next interactive Kiro session
#   4. On next session start, agentSpawn hook picks up the findings
#
# Cron: 0 9 * * 1 ~/.kiro/scripts/self-evolve.sh
# Manual: ~/.kiro/scripts/self-evolve.sh

set -uo pipefail

KIRO_HOME="${KIRO_HOME:-$HOME/.kiro}"
SCRIPTS_DIR="$KIRO_HOME/scripts"
LOG_FILE="$SCRIPTS_DIR/evolve.log"
STAGING_DIR="$SCRIPTS_DIR/staging"
REPORT_FILE="$SCRIPTS_DIR/latest-findings.md"
INBOX_FILE="$KIRO_HOME/steering/evolution-inbox.md"

mkdir -p "$STAGING_DIR" "$SCRIPTS_DIR"

TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')
log() { echo "[$TIMESTAMP] $1" | tee -a "$LOG_FILE"; }

log "=== Self-evolution started (Enterprise mode) ==="

# --- PHASE 1: Web Research (no auth needed) ---

fetch_page() {
    curl -sL --max-time 15 "$1" 2>/dev/null | sed 's/<[^>]*>//g' | tr -s ' \n' | head -300
}

github_search() {
    curl -sL "https://api.github.com/search/repositories?q=$1&sort=updated&per_page=10" 2>/dev/null | python3 -c "
import json,sys
try:
    data = json.load(sys.stdin)
    for r in data.get('items',[])[:10]:
        print(f\"- [{r['full_name']}]({r['html_url']}) ⭐{r['stargazers_count']} — {r['description'][:80] if r.get('description') else 'No description'}\")
except: pass
" 2>/dev/null || echo "GitHub fetch failed"
}

log "Fetching latest from all sources..."

# --- Kiro ---
log "  Checking Kiro changelog..."
KIRO_CHANGELOG=$(fetch_page "https://kiro.dev/changelog/cli/" | grep -iE "(release|feature|skill|agent|hook|mcp|power|subagent)" | head -20)

# --- Claude Code ---
log "  Checking Claude Code blog..."
CLAUDE_CODE_BLOG=$(fetch_page "https://claude.com/blog" | grep -iE "(subagent|hook|agent.team|multi-agent|workflow|skill|custom agent)" | head -15)
CLAUDE_CODE_DOCS=$(fetch_page "https://code.claude.com/docs/en/overview" | grep -iE "(new|feature|agent|hook|skill|workflow)" | head -15)

# --- Cursor ---
log "  Checking Cursor updates..."
CURSOR_BLOG=$(fetch_page "https://www.cursor.com/blog" | grep -iE "(agent|workflow|background|multitask|worktree|best-of|hook|automation)" | head -15)
CURSOR_CHANGELOG=$(fetch_page "https://www.cursor.com/changelog" | grep -iE "(agent|multi|parallel|workflow|automation)" | head -15)

# --- OpenAI Codex ---
log "  Checking Codex CLI..."
CODEX_UPDATES=$(fetch_page "https://github.com/openai/codex/releases" | grep -iE "(release|feature|agent|multi|workflow|hook)" | head -15)

# --- GitHub: MCP servers for infra ---
log "  Searching GitHub for MCP servers..."
MCP_SERVERS=$(github_search "mcp+server+terraform+OR+aws+OR+infrastructure")

# --- GitHub: Kiro community ---
log "  Searching GitHub for Kiro community..."
KIRO_COMMUNITY=$(github_search "kiro+skills+OR+kiro+agents+OR+kiro+steering+OR+kiro+power")

# --- GitHub: Claude Code configs ---
log "  Searching GitHub for Claude Code patterns..."
CLAUDE_COMMUNITY=$(github_search "claude-code+agents+OR+claude-code+hooks+OR+claude-code+skills+OR+CLAUDE.md+best+practices")

# --- GitHub: Cursor rules/configs ---
log "  Searching GitHub for Cursor patterns..."
CURSOR_COMMUNITY=$(github_search "cursor+rules+OR+cursorrules+OR+cursor+agents+infrastructure+terraform")

# --- GitHub: Multi-agent patterns ---
log "  Searching GitHub for multi-agent patterns..."
AGENT_PATTERNS=$(github_search "multi-agent+orchestration+OR+agentic+workflow+infrastructure+2026")

# --- PHASE 2: Generate Report ---

cat > "$REPORT_FILE" << EOF
# Kiro Self-Evolution Report
Generated: $TIMESTAMP

## Kiro CLI Updates
$KIRO_CHANGELOG

## Claude Code — New Patterns & Features
### Blog
$CLAUDE_CODE_BLOG
### Docs
$CLAUDE_CODE_DOCS
### Community (GitHub)
$CLAUDE_COMMUNITY

## Cursor — New Workflows & Approaches
### Blog
$CURSOR_BLOG
### Changelog
$CURSOR_CHANGELOG
### Community (GitHub)
$CURSOR_COMMUNITY

## OpenAI Codex CLI
$CODEX_UPDATES

## Multi-Agent Patterns (GitHub)
$AGENT_PATTERNS

## New MCP Servers (Infrastructure/Terraform/AWS)
$MCP_SERVERS

## Kiro Community (Skills/Agents/Steering)
$KIRO_COMMUNITY

## Integration Recommendations
When reviewing these findings, look for:
1. **Claude Code patterns** → Convert hooks/custom agents to Kiro agent JSON + hooks format
2. **Cursor workflows** → Adapt multi-agent racing/worktree patterns to Kiro subagent parallel execution
3. **New MCP servers** → Add useful ones to ~/.kiro/settings/mcp.json
4. **Community skills** → Clone and adapt to ~/.kiro/skills/
5. **Codex approaches** → Integrate useful CLI automation patterns into steering

Ask: "Read ~/.kiro/scripts/latest-findings.md and integrate anything useful"
EOF

log "✅ Report generated: $REPORT_FILE"

# --- PHASE 3: Update Inbox Steering (auto-loaded next session) ---

cat > "$INBOX_FILE" << EOF
---
inclusion: always
---

# Evolution Inbox (Auto-Updated Weekly)

Last checked: $TIMESTAMP

## Pending Review

New findings are available at \`~/.kiro/scripts/latest-findings.md\`.

When the user starts a session, proactively mention:
"I have new findings from the weekly self-evolution check. Want me to review and integrate them?"

Only mention this ONCE per session. If the user declines, don't bring it up again.
EOF

log "✅ Inbox steering updated"

# --- PHASE 4: Validate current setup ---
CURRENT_VERSION=$(kiro-cli --version 2>/dev/null | awk '{print $2}' || echo "unknown")
SKILLS_COUNT=$(find "$KIRO_HOME/skills" -name "SKILL.md" 2>/dev/null | wc -l | tr -d ' ')
AGENTS_COUNT=$(find "$KIRO_HOME/agents" -name "*.json" 2>/dev/null | wc -l | tr -d ' ')

ERRORS=0
for f in "$KIRO_HOME/agents"/*.json; do
    [ -f "$f" ] && ! python3 -c "import json; json.load(open('$f'))" 2>/dev/null && ERRORS=$((ERRORS+1))
done

SUMMARY="Kiro v$CURRENT_VERSION | $SKILLS_COUNT skills | $AGENTS_COUNT agents | $ERRORS errors"
log "Summary: $SUMMARY"
log "=== Self-evolution complete ==="
echo "$SUMMARY"
