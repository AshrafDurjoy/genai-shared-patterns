---
name: goal
description: Set a persistent session goal that keeps the agent focused across turns. Use when starting a focused work session, when user says "goal", "focus on", "this session is for", or when multiple tasks risk drift.
---

# Session Goal

Lock this session to a single goal. Every response should advance this goal. If a request drifts off-goal, flag it and ask whether to switch goals or defer.

## When Invoked

Ask: "What's the goal for this session?" (unless the user already stated it)

Then:
1. State the goal back in one sentence
2. Identify 3-5 sub-tasks that advance it
3. Track progress as tasks complete

## Behavior While Active

- Start each response with a brief progress check against the goal
- If user asks something unrelated: "That's outside our current goal ([goal]). Want me to handle it anyway, or defer?"
- When goal is complete: announce it, summarize what was done, ask "New goal?"

## Goal Format

```
🎯 GOAL: [one sentence]
Progress: [X/Y tasks done]
Current: [what we're working on now]
```

Keep this visible at the top of substantive responses (not quick answers).
