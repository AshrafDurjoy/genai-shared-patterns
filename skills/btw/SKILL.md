---
name: btw
description: "Quick side-question without interrupting current work. Use when user says 'btw', 'quick question', 'side question', or 'while you're at it, what is...'. Spawns a subagent so the answer doesn't pollute main context."
---

# BTW (Side Question)

Answer a quick side-question without polluting the main conversation context.

## When to Use

- User prefixes with "btw", "quick question", "side question"
- User asks something unrelated to the current task mid-flow
- Any single-turn factual lookup that doesn't need tool access

## How It Works

1. Spawn a subagent with the user's question
2. Pass `relevant_context`: current working directory, repo name, and the question
3. Subagent answers in a single turn (no tool calls unless absolutely necessary)
4. Return the answer inline, short and direct
5. Main context stays clean for the primary task

## Rules

- **Max 5 sentences** in the answer, this is a quick lookup, not a deep dive
- **No tool calls** in the subagent unless the question requires verification against actual code
- **Don't derail** - after answering, immediately resume the primary task
- **If the question is actually related to current work**, don't use btw, answer directly in context (it's relevant)
- **If the question needs a long answer**, say "That needs a deeper look, want me to dig in after I finish this?"
