---
name: compounding-engineering
description: "Auto-capture corrections into steering so mistakes never repeat. Use when user corrects the agent, says 'no', pushes back, or provides the right answer. Every correction compounds into permanent improvement."
---

# Compounding Engineering

Every correction makes every future session better. When the user pushes back or corrects you, automatically persist that lesson into the appropriate steering file or CONTEXT.md so it never happens again.

## When to Trigger

- User says "no", "wrong", "not like that", "actually...", "I said..."
- User provides a correction (right answer after wrong one)
- User pushes back on an approach
- User repeats themselves (you forgot something they told you before)
- User says "remember this", "always do X", "never do Y"

## Process

1. **Detect the correction** - what did I get wrong?
2. **Extract the rule** - what's the generalisable lesson?
3. **Classify the target** - where should this live?
4. **Write it** - append to the appropriate file
5. **Confirm** - brief acknowledgment: "Added to [target]: [rule summary]"

## Classification

| Correction type | Target file |
|---|---|
| Code style/convention | Workspace steering or CONTEXT.md |
| Tool preference ("use X not Y") | {{CONFIG_DIR}}/steering/ |
| Domain knowledge | Repo CONTEXT.md |
| Workflow preference | {{CONFIG_DIR}}/steering/ |
| Anti-pattern ("never do X") | {{CONFIG_DIR}}/steering/anti-patterns.md |
| Project-specific rule | Project-level steering |

## Format

Append as a concise rule:

```markdown
- **[Category]**: [The rule]. (Source: user correction, {date})
```

## Rules

- **Never argue with the correction** - if the user says it's wrong, it's wrong
- **Generalise when possible** - "don't use enums" is better than "don't use enum in auth.ts"
- **Don't duplicate** - check if the rule already exists before adding
- **Keep it atomic** - one rule per entry, under 2 lines
- **Confirm briefly** - don't make a big deal of it, just note it was saved
- **If unsure where it goes**, default to {{CONFIG_DIR}}/evolution/learnings.md with tag `#correction`

## Negative Feedback Loop

When a correction happens:
1. Log immediately (one-strike, no waiting for second occurrence)
2. Check if correction invalidates an existing skill/steering rule - fix it NOW
3. If 3+ corrections share a tag - promote to steering (permanent)
4. Notify user of any file updates: "Updated {file}: {summary}"

This creates a self-improving system: corrections compound, learnings accumulate, rules auto-promote, fewer corrections over time.
