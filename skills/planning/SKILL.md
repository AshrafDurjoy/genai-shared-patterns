---
name: planning
description: "Grilling, PRDs, issue breakdown, session goals, and triage. Use when stress-testing plans, creating PRDs, breaking work into tickets, or triaging issues."
---

# Planning

Unified skill for grilling, PRDs, issue breakdown, session goals, and triage.

## When to Use

- Stress-testing a plan or design ("grill me")
- Creating PRDs from conversation context
- Breaking plans into issue tracker tickets
- Setting session focus goals
- Triaging incoming issues

## Grill Me

Rules:
- One question at a time, wait for feedback
- Provide your recommended answer with each question
- If a question can be answered by exploring the codebase, explore instead of asking

## To PRD

Synthesise current conversation context into a PRD. Do NOT interview, just synthesise.

Structure:
1. **Problem Statement** - from user's perspective
2. **Solution** - from user's perspective
3. **User Stories** - extensive numbered list (As a..., I want..., so that...)
4. **Implementation Decisions** - modules, interfaces, architecture, schemas (no file paths)
5. **Testing Decisions** - what to test, which modules, prior art
6. **Out of Scope**
7. **Further Notes**

## To Issues

Break a plan into independently-grabbable vertical slices (tracer bullets).

### Vertical Slice Rules
- Each slice: thin but COMPLETE path through ALL layers (schema, API, UI, tests)
- Demoable/verifiable on its own
- Many thin slices > few thick ones
- Mark as HITL (needs human) or AFK (agent can do it)

### Issue Template
```markdown
## What to build
[End-to-end behaviour description, not layer-by-layer]

## Acceptance criteria
- [ ] Criterion 1
- [ ] Criterion 2

## Blocked by
[Reference or "None - can start immediately"]
```

## Session Goal

Lock the session to a single goal. Track progress, flag drift.

If user drifts: "That's outside our current goal. Handle it anyway, or defer?"

## Triage

Move issues through states: `needs-triage` - `needs-info` / `ready-for-agent` / `ready-for-human` / `wontfix`.

### Workflow
1. **Gather** - read full issue, prior triage notes, related code
2. **Recommend** - category (bug/enhancement) + state + reasoning
3. **Reproduce** (bugs) - trace code, run tests, confirm repro
4. **Grill** (if needed) - flesh out requirements
5. **Apply** - post agent brief, needs-info template, or close with explanation
