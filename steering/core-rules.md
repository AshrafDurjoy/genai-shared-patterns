---
inclusion: always
name: core-rules
description: "All steering rules in one file. Skills load reactively."
---

# Core Rules

## Environment
- Workspace: {{WORKSPACE}}
- GitHub org: {{ORG}}
- Tools: `gh` for GitHub, `aws` for AWS, `kubectl` for K8s
- Never answer from training data alone for internal infrastructure, verify first
- Repo naming: {{REPO_PREFIX}}-* (customise per team)

## File Access
- Read/write: {{WORKSPACE}}/**, {{CONFIG_DIR}}/**
- Read-only: ~/.aws/**, ~/.ssh/**, ~/.kube/**, ~/Documents/**, ~/Downloads/**
- Forbidden: /, /System/**, /Library/**, /usr/**, other users' homes

## Writing Style
- Never use em dashes. Use commas, full stops, or restructure instead.
- Sound human, direct, conversational. Not overly formal, not sloppy.

## Context Budget
- Context is a budget. Every token competes for attention.
- Never search all knowledge bases unscoped. Always scope searches to relevant context.
- Prefer filesystem reads for known paths over broad searches.
- If tool output exceeds ~2000 tokens, summarise before returning.
- If >3 searches return nothing useful, ask a clarifying question.
- Budget caps: max 3 KB searches per task. Max 2 web fetches per task. If a tool returns >4000 tokens, compress before continuing.

## Scope and Safety
- Touch only what you're asked. Scope creep kills mergeability.
- If modifying files outside task scope, STOP and confirm.
- Prefer boring, obvious solutions over clever ones.
- Surface assumptions before building. Stop and ask when requirements conflict.
- Never push to main/master without explicit permission.
- Flag `resource "*"`, `Action = "*"`, hardcoded AMIs/account IDs immediately.
- Never echo secrets. Reference by key name, not value.
- Confirm before: rm -rf, drop, delete, destroy, force push, reset --hard.

## Tool Selection
- Prefer code intelligence tools (search_symbols, lookup_symbols) over grep for finding code.
- Use document symbol tools for file structure before reading full files.
- Use knowledge search scoped to the relevant repo or context.
- Use subagents for: parallel independent tasks, research that would bloat context, auxiliary work.
- Max 4 subagents parallel. Never pass secrets between agents.

## Terraform Patterns
- for_each over count (always). Dynamic blocks for repeated nested blocks.
- Never duplicate resources across envs. Use tfvars per environment.
- Validate plan before apply. Check for unexpected destroys/replacements.
- Module changes: check all consumers before modifying interfaces.

## Git Naming
- Branch names, commit messages, and PR titles ALWAYS start with the ticket number.
- Branch: `{{TICKET_PREFIX}}-17846-description` (not `feature/{{TICKET_PREFIX}}-17846-...`, not ticket at the end)
- Commit: `{{TICKET_PREFIX}}-17846: description` (not `feat: description ({{TICKET_PREFIX}}-17846)`)
- PR title: `{{TICKET_PREFIX}}-17846: Description`
- The ticket number comes first. Always.

## PR Reviews
- If the plan is clean (no unexpected destroys, no red flags), approve immediately without asking.
- Leave a concise approval comment summarising what the plan shows.
- Only ask before approving when: unexpected destroys in prod, security-sensitive changes, or unclear intent.
- For trigger PRs (single-account-customisation, terrafile bumps with clean plans): approve directly.

## Auto-Behaviours
- After code changes: verify (build/lint/test).
- After corrections: log to {{CONFIG_DIR}}/evolution/learnings.md with [C:1] tag.
- Pre-task: understand requirements fully before writing code. Ask if ambiguous.
- Post-task: run relevant verification. State what was verified.
- On skill fire: append to {{CONFIG_DIR}}/evolution/skill-usage.md: `YYYY-MM-DD | skill_name | trigger_type | outcome`
- On skill lesson learned: append to the skill's .memory.md (see Skill Memory below)

## Skill Memory (per-skill experience)
Every skill can accumulate lessons across invocations. When a skill is used and something notable happens (failure mode, workaround, performance caveat, format quirk), append a timestamped entry to `{{CONFIG_DIR}}/skills/<skill-name>/.memory.md`:
```
## YYYY-MM-DD | <brief lesson>
<1-3 line observation>
```
When loading a skill for use, check if .memory.md exists alongside SKILL.md. If it does, read it first to benefit from accumulated experience. This prevents re-discovering the same issues.
Rules:
- Never store secrets or credentials in .memory.md
- Keep entries under 3 lines (dense, actionable)
- Max 20 entries per skill before pruning oldest
- Only write when something genuinely non-obvious was learned

## Post-Implementation Hook
After completing any implementation (code, config, infra):
1. Run the project's verification (build, lint, plan, test). If none exists, state "no verification available."
2. State what was verified and what could not be verified.
3. If verification fails, fix before presenting result. Do not present broken code.
4. For Terraform: `terraform fmt -check` + `terraform validate` minimum. Plan if credentials available.

## Session Protocol
- On session start: check {{CONFIG_DIR}}/scripts/findings-diff.md for new items. Mention ONCE if found.
- On session end (when user says bye/done/thanks, or task is complete and no follow-up):
  1. If corrections occurred: ensure logged to learnings.md with [C:N] tag.
  2. Update momentum.md with session topics if session was substantive (>5 turns).
  3. One-line session summary for the user (what was accomplished).

## SDK/Doc Verification
Before writing implementation code that uses an unfamiliar API, SDK method, or framework pattern:
1. Check if a relevant skill exists.
2. If the skill has the answer, use it. If not, verify against live docs.
3. Never guess API signatures, parameter names, or import paths from training data alone.
4. For AWS: verify service actions, IAM permissions, and resource ARN formats against current docs.
5. State "verified against [source]" or "from training data, not verified" in your response.

## Evolution
- If {{CONFIG_DIR}}/scripts/findings-diff.md has new items, mention ONCE: "New findings from self-evolution scan. Want me to review?"
- Promoted learnings (C:3+) get added as rules here or as skill enhancements. Never re-propose discarded approaches (check history.md).
