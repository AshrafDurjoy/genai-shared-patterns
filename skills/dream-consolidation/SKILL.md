# Dream Consolidation

Trigger: "dream", "consolidate", "run dream", or auto at session start when thresholds met.

## Thresholds (any one)
- learnings.md >10 entries
- 5+ sessions since last dream AND >3 entries
- 24h+ since last dream AND >5 entries

## Process
1. Read: learnings.md, history.md, skills/ inventory
2. Check eval gate: if `{{CONFIG_DIR}}/evolution/.eval_blocked` exists, SKIP promotions (report why, continue with archive/research)
3. Identify C:3+ candidates for promotion
4. **Approval gate**: Present each candidate with:
   - The learning text
   - Proposed target (steering rule, skill enhancement, or new skill)
   - Risk assessment (could this be wrong? what's the blast radius?)
   - Ask: "Promote these? [yes/skip/edit]"
5. On approval: promote to target. On skip: leave at C:3, revisit next cycle.
6. Archive: entries >30 days with C:1, or already promoted
7. Web research (2-3 queries in main session): AI agent updates, trends, GitHub trending
8. Append summary to history.md (promoted, archived, emerging C:2 patterns, health)
9. MANDATORY: `date +%s > {{CONFIG_DIR}}/evolution/.last_dream && echo "0" > {{CONFIG_DIR}}/evolution/.session_count`

## Approval Gate Rules
- Never auto-promote without presenting to user first
- If running headless (automated), PROPOSE only: write candidates to `{{CONFIG_DIR}}/evolution/promotion-candidates.md` and mention at next interactive session
- The eval gate (.eval_blocked) is a hard block: if any eval scenario is failing, no promotion is allowed regardless of approval

## Constraints
- Web research in main session only (subagents may lack web_search)
- Max 3 web searches
- Keep history.md entries under 20 lines
