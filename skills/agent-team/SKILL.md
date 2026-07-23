---
name: agent-team
description: Orchestrate multiple subagents that build on each other's findings — mimicking Claude Code Agent Teams. Use when a task needs agents to coordinate, challenge each other, or work on the same problem from different angles. Triggers on "agent team", "collaborate", "multiple perspectives", "challenge this".
---

# Agent Team (Coordinated Multi-Agent)

Mimics Claude Code's Agent Teams — multiple agents that coordinate through shared state.

## How It Works

Since Kiro subagents can't talk directly to each other, the main agent acts as the **relay**:

```
Subagent A runs → results stored in memory
                → Main agent passes A's findings TO Subagent B
                         → B challenges/builds on A's work
                                  → Main agent synthesizes
```

## Execution Pattern

### Phase 1: Parallel Independent Analysis
Spawn 2-3 subagents simultaneously with the SAME task but DIFFERENT roles:
- Agent A: "Propose a solution for [task]"
- Agent B: "Propose a DIFFERENT solution for [task], optimizing for [different constraint]"

### Phase 2: Cross-Challenge (Sequential)
Take Agent A's output and pass it to a NEW subagent:
- Agent C: "Here is a proposed solution: [A's output]. Find flaws, edge cases, and weaknesses. Be adversarial."

Take Agent B's output and do the same:
- Agent D: "Here is a proposed solution: [B's output]. Find flaws, edge cases, and weaknesses. Be adversarial."

### Phase 3: Synthesis
Main agent combines all findings:
- What both approaches agree on (high confidence)
- Where they disagree (needs human decision)
- Flaws found by challengers (must fix)
- Final recommendation with tradeoffs

## When to Use
- Architecture decisions with multiple valid approaches
- Security review where one reviewer might miss something
- Complex Terraform changes where blast radius is unclear
- Any task where "two heads are better than one"
