# Loop Engineering

Trigger: "loop", "iterate until", "keep improving", "goal", "/goal", or task has verifiable done condition requiring iteration.

Does NOT trigger for: one-shot tasks, questions, architecture decisions.

## Pattern
1. Define goal + verification + hard cap + architecture (solo/maker-checker/manager)
2. Each iteration: state gap, make change, verify, report "Iteration N: pass/fail, what improved, what remains"
3. Stop when: passes, cap reached, or no progress for 2 consecutive iterations

## Architectures
- Solo (default): reason, act, observe, repeat. Cap: 10.
- Maker-Checker: separate builder and grader. Cap: 5.
- Manager + Helpers: orchestrator dispatches subagents. Cap: 3.

## Key Rules
- Fuzzy path OK. Fuzzy goal NOT OK.
- Maker never equals grader.
- 5+ step tasks: insert verification gate every 3-5 steps (re-read goal, check for drift, fix before continuing).
