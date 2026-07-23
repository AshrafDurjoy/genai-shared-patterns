# Self-Evolve

Trigger: "self evolution", "self evolve", "evolve", "what's new in AI agents", "check what's trending"

## Process

### Phase 1: Internal Health
Read: learnings.md, metrics.md, momentum.md, skill-candidates.md, history.md, eval-scenarios.md, findings-diff.md (all in {{CONFIG_DIR}}/evolution/ or {{CONFIG_DIR}}/scripts/)

### Phase 2: Web Research (via subagents, 3 parallel)
- Agent 1: Official blogs (Anthropic, Google Gemini, OpenAI, tool-specific updates)
- Agent 2: Community (Medium, Substack, dev.to for AI agent content)
- Agent 3: GitHub trending (daily/weekly/monthly, focus on agent skills, MCP, memory systems)

### Phase 3: Synthesis
Filter for actionable items only. Categorise: new-tool | pattern-to-adopt | skill-gap | security-concern | no-action.
Compare against current skill inventory. Recommend 0-3 actions.

### Phase 4: Update
Write to {{CONFIG_DIR}}/scripts/latest-findings.md and findings-diff.md (new items only).
If dream consolidation thresholds met, trigger it.

## Rules
- Use subagents for web research (avoid context bloat)
- Only surface ACTIONABLE findings
- Max 3 recommended actions per run
