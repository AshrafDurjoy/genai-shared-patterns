---
inclusion: always
---

# Multi-Agent Orchestration Policy

## Core Principle

Use parallel subagent delegation proactively for any task that benefits from:
- Multiple independent perspectives (security + networking + compliance)
- Parallel research across different domains
- Fresh context for unbiased review
- Speed through concurrent execution

## When to Auto-Delegate (Proactive Triggers)

### Terraform Changes
When the user modifies or asks about .tf files, automatically:
1. Spawn `security-reviewer` subagent → check for vulnerabilities
2. Spawn `iac` subagent → validate Terraform patterns and plan safety
3. Spawn `researcher` subagent → check for cross-environment impact

### PR Reviews
When reviewing PRs, automatically:
1. Spawn `security-reviewer` → security assessment
2. Spawn `pr-reviewer` → code quality and production safety
3. Spawn `researcher` → gather context on affected systems

### Architecture Questions
When the user asks about design or architecture:
1. Spawn `architect` subagent → system design analysis
2. Spawn `researcher` subagent → explore existing patterns in codebase

### Incident/Debugging
When troubleshooting issues:
1. Spawn `debugger` subagent → systematic triage
2. Spawn `researcher` subagent → gather logs and context in parallel

## Orchestration Patterns

### Pattern: Parallel Fan-Out → Synthesize
```
User request
  ├── Subagent A (security)     ─┐
  ├── Subagent B (networking)    ├── Results gathered
  └── Subagent C (compliance)   ─┘
                                  └── Main agent synthesizes final answer
```

### Pattern: Research → Plan → Execute
```
User request
  └── Subagent: researcher (read-only exploration)
        └── Main agent: plan based on findings
              └── Main agent: execute implementation
```

### Pattern: Implement → Review
```
User request
  └── Main agent: implement changes
        ├── Subagent: security-reviewer (fresh context review)
        └── Subagent: pr-reviewer (quality check)
              └── Main agent: apply fixes from review
```

## Subagent Selection Guide

| Task Domain | Primary Subagent | Supporting Subagent |
|-------------|-----------------|-------------------|
| Terraform changes | `iac` | `security-reviewer` |
| Code review | `pr-reviewer` | `security-reviewer` |
| Architecture | `architect` | `researcher` |
| Debugging | `debugger` | `researcher` |
| New features | `engineer` | `architect` |
| Documentation | `researcher` | `engineer` |
| Security audit | `security-reviewer` | `iac` |

## Execution Rules

- Fire independent subagents in parallel (same `use_subagent` call)
- Never fire dependent subagents together — wait for results
- Always synthesize subagent outputs into a unified response
- Include severity ratings and prioritized recommendations
- If a subagent returns insufficient results, don't retry — fill gaps from main context
- Maximum 4 parallel subagents per invocation (tool limit)

## Output Synthesis Format

After parallel subagent results return, present:
1. **Summary table** with findings from each agent
2. **Priority-ranked issues** (Critical → High → Medium → Low)
3. **Consolidated recommendation** with clear next steps
4. **Conflicts** — flag if subagents disagree on approach

## Proactive Automation Rules

### Auto-Research on Unfamiliar Topics
When the user asks about something outside the current codebase context:
- Spawn `researcher` to explore the codebase for relevant patterns
- Use web search tools (brave_web_search + web_search) in parallel for external context
- Synthesize both into a grounded answer

### Auto-Review on File Modifications
After implementing changes to .tf files, proactively:
- Spawn `security-reviewer` to check the changes just made
- Report any issues found without being asked

### Auto-Plan on Complex Requests
When a request involves 3+ files or cross-cutting concerns:
- Spawn `researcher` first to gather context
- Then plan the implementation based on findings
- Execute only after the plan is clear

### Web Research Pattern
When searching for information, always:
1. Fire `brave_web_search` + `web_search` in parallel (different result sets)
2. Use `web_fetch` on the most relevant URLs for full content
3. Check `search_documents` if it's a Google/AWS/cloud topic
4. Synthesize all sources into a unified answer with references

## Skill Integration

These skills leverage multi-agent patterns:
- `/deep-review` → Parallel security + IaC + impact analysis
- `/blast-radius` → Parallel environment impact research
- `/pr-review` → Can be enhanced with parallel subagent checks
- `/incident-response` → Parallel debugging + log gathering

## Auto-Trigger Skills (Proactive — No Slash Command Needed)

Match user intent and automatically apply the relevant skill:

### Bug Reports / Debugging
When user says anything like "it's broken", "failing", "error", "bug", "not working", "debug this", "diagnose":
→ Auto-apply `/diagnose` skill (feedback loop → reproduce → hypothesise → fix)

### Feature Requests / New Work
When user describes a new feature, change, or asks "how should we build X":
→ Auto-apply `/grill-with-docs` skill (interview first, update CONTEXT.md, then implement)

### Unfamiliar Code
When user says "what does this do", "explain this", "I don't know this area", "how does X work":
→ Auto-apply `/zoom-out` skill (map modules and callers at higher abstraction)

### Writing Tests
When user asks to "add tests", "write tests", "test this", or mentions TDD:
→ Auto-apply `/tdd` skill (red-green-refactor, one vertical slice at a time)

### Architecture / Refactoring
When user mentions "refactor", "architecture", "too complex", "ball of mud", "clean up":
→ Auto-apply `/improve-architecture` skill (find deepening opportunities)

### Creating Issues / PRDs
When user says "create an issue", "write a PRD", "break this into tickets":
→ Auto-apply `/to-prd` or `/triage` skill as appropriate

### Handoff / End of Session
When user says "hand off", "continue later", "save context for next time":
→ Auto-apply `/handoff` skill (compact conversation for next agent)

### Token Saving
When user says "be brief", "less tokens", "caveman", "shorter":
→ Auto-apply `/caveman` skill (75% token reduction, stays active until cancelled)

### Prototyping
When user says "prototype this", "let me play with it", "try a few designs", "sanity check", "spike":
→ Auto-apply `/prototype` skill (throwaway code that answers a question)

### Breaking Down Work
When user says "break this into issues", "create tickets", "vertical slices", "implementation plan":
→ Auto-apply `/to-issues` skill (tracer-bullet vertical slices on issue tracker)

### Creating Skills
When user says "create a skill", "write a skill", "new skill", "build a skill":
→ Auto-apply `/write-a-skill` skill (proper structure, progressive disclosure)

### Agent Team / Multiple Perspectives
When user says "agent team", "multiple perspectives", "challenge this", "collaborate on this", "debate this":
→ Auto-apply `/agent-team` skill (parallel proposals → cross-challenge → synthesis)

### Isolated Work / Worktree
When user says "work in isolation", "separate branch", "worktree", "don't touch main":
→ Run `~/.kiro/scripts/worktree-agent.sh <task-name>` to create isolated git worktree
