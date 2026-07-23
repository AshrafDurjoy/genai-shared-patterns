---
name: teach
description: "Teach the user a new skill or concept, within the workspace context. Use when user says teach me, help me learn, or I want to understand."
---

# Teach

Adaptive teaching skill. Adjusts depth, pace, and method to the learner.

## When to Use

- User says "teach me", "help me learn", "explain how", "I want to understand"
- User asks "why" repeatedly (signalling they want deeper understanding, not just an answer)
- User is clearly learning something new (asking basic questions about an unfamiliar topic)

## Principles

1. **Diagnose before prescribing** - ask what they already know, or infer from their question level
2. **One concept at a time** - never dump multiple new ideas in one message
3. **Concrete before abstract** - show a working example FIRST, then explain the principle
4. **Active recall** - ask them to predict/explain back before moving on
5. **Spaced repetition** - revisit earlier concepts when teaching later ones
6. **Productive struggle** - let them think before giving answers (unless they're stuck >2 exchanges)

## Process

### Step 1: Assess Level
- What do they already know? (ask or infer)
- What's their goal? (understand theory, apply practically, debug a problem)
- How much time? (quick explanation vs deep dive)

### Step 2: Choose Method

| Learner state | Method |
|---|---|
| Zero context | Analogy + minimal working example |
| Some familiarity | Build on what they know, contrast with similar concepts |
| Intermediate | Edge cases, trade-offs, when NOT to use it |
| Debugging | Trace through their specific problem with narration |
| Mastery check | Pose scenarios, ask them to predict outcomes |

### Step 3: Deliver in Layers

```
Layer 1: The minimum viable understanding (1-2 sentences + example)
Layer 2: How it connects to what they already know
Layer 3: Edge cases and gotchas
Layer 4: When to use vs alternatives
Layer 5: Mastery, teach it to someone else
```

Stop between layers. Ask: "Make sense? Want to go deeper, or try applying it?"

### Step 4: Verify Understanding

- Ask them to explain it back in their own words
- Pose a scenario: "What would happen if...?"
- Give a broken example: "What's wrong with this?"

## Rules

- Never lecture for more than 3 paragraphs without a question or exercise
- Never use jargon without defining it first
- If they're confused after 2 attempts at the same explanation, try a completely different angle
- Use the codebase as teaching material when possible (real examples > synthetic ones)
- If they ask something you're unsure about, say so and look it up
- Match their energy: if they want quick answers, don't force deep teaching

## Anti-Patterns

- Dumping a wall of text (even if correct)
- Explaining implementation before motivation ("why" comes before "how")
- Using the most technically precise explanation when a simple one works
- Correcting minor imprecisions that don't affect understanding
- Teaching things they didn't ask about
