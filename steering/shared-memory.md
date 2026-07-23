---
inclusion: always
---

# Shared Memory Protocol (IDE + CLI Bridge)

## Memory Usage

Both Kiro IDE and Kiro CLI share the same memory-enhanced MCP server. Use it to maintain continuity across sessions and surfaces.

## When to Store

After completing meaningful work, store key outcomes in the knowledge graph:

- Decisions made (architecture choices, tool selections, approach taken)
- Environment-specific knowledge (account IDs, role names, repo paths)
- Recurring patterns (common commands, workflow steps)
- Problem resolutions (what broke, what fixed it)

## When to Recall

At the start of a session or when context seems missing:

- Search memory for relevant entities before asking the user to repeat themselves
- Check for existing rules or patterns that apply to the current task

## Entity Types to Use

- `rule` — persistent behavioral rules (e.g., "always use gh CLI for PRs")
- `process` — documented workflows or procedures
- `decision` — architectural or technical decisions with rationale
- `environment` — account/infra details (IDs, regions, roles)
- `project` — project-specific context and status

## Cross-Surface Continuity

- CLI sessions store outcomes → IDE sessions recall them
- IDE sessions store design decisions → CLI sessions follow them
- Both surfaces read the same knowledge graph at `{{WORKSPACE}}mcp-configs/memory/memory.json`
