# Knowledge Lint

Trigger: "lint knowledge", "health check", "check CONTEXT files", "audit knowledge base"

## Scope
- `all` (default): all repos with CONTEXT.md
- `repo:<name>`: specific repo
- `graph`: knowledge graph entities only

## Checks
1. Orphaned CONTEXT.md: exists but never referenced in CONTEXT-MAP, dependency files, or knowledge graph
2. Broken cross-refs: CONTEXT-MAP points to non-existent repos
3. Stale content: CONTEXT.md >30 days older than repo's last commit
4. Contradictions: conflicting claims about module responsibilities or dependencies across CONTEXT files
5. Missing cross-refs: modules used but not in upstream-dependencies, calls not in CONTEXT-MAP
6. Knowledge graph staleness: entities referencing deleted files or renamed modules

## Output
Report with counts per category, then summary line: Total issues N, Health HEALTHY/NEEDS ATTENTION/UNHEALTHY.
Append summary to {{CONFIG_DIR}}/evolution/lint-log.md.

## Constraints
- READ-ONLY. Never auto-fix. Only report.
- Incremental: changed files + 1st degree neighbours, not full scan.
