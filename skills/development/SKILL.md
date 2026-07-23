---
name: development
description: "Unified skill for diagnosis, TDD, simplification, architecture improvement, and prototyping. Use when debugging, writing tests, refactoring, or building prototypes."
---

# Development

Unified skill for diagnosis, TDD, simplification, architecture improvement, and prototyping.

## When to Use

- Debugging hard bugs or performance regressions
- Test-driven development (red-green-refactor)
- Simplifying overly complex code
- Finding architectural improvement opportunities
- Prototyping to answer design questions

## Diagnose (Hard Bugs)

### Phase 1: Build a Feedback Loop (THE skill)

If you have a fast, deterministic, agent-runnable pass/fail signal for the bug, you will find the cause. Spend disproportionate effort here.

Ways to construct one (try in order):
1. Failing test at the seam closest to the bug
2. Curl/HTTP script against dev server
3. CLI invocation with fixture, diffing against known-good
4. Headless browser script (Playwright)
5. Replay captured trace through code path in isolation
6. Throwaway harness (minimal subset, mocked deps)
7. Property/fuzz loop (1000 random inputs)
8. Bisection harness (`git bisect run`)
9. Differential loop (old vs new version)

**If you cannot build a loop, stop and say so.** Ask for access, captured artifacts, or permission to instrument.

### Phase 2-6: Execute

2. **Reproduce** - confirm the loop produces the failure the user described
3. **Hypothesise** - generate 3-5 ranked, falsifiable hypotheses before testing any
4. **Instrument** - one variable at a time, tagged debug logs `[DEBUG-xxxx]`
5. **Fix** - regression test before fix (if correct seam exists), then fix
6. **Cleanup** - remove debug instrumentation, state findings in commit message

## TDD (Test-Driven Development)

### Core Rules
- Tests verify **behaviour** through public interfaces, not implementation
- **Vertical slices**: one test, one implementation, repeat (never horizontal)
- Each test should survive an internal refactor
- Never refactor while RED, get to GREEN first

### Cycle
```
RED:   Write test for ONE behaviour - test fails
GREEN: Write minimal code to pass - test passes
REFACTOR: Clean up, deepen modules, run tests
```

### Anti-Patterns
- Writing all tests first, then all implementation (horizontal slicing)
- Testing private methods or internal collaborators
- Tests that break on refactor without behaviour change
- Mocking things you own (prefer integration-style tests)

## Improve Architecture

### Vocabulary (use these terms exactly)
- **Module** - anything with an interface and an implementation (function, class, package, slice)
- **Interface** - everything a caller must know: types, invariants, error modes, ordering, config
- **Depth** - leverage at the interface. **Deep** = high leverage. **Shallow** = interface nearly as complex as implementation.
- **Seam** - where behaviour can be altered without editing in place
- **Adapter** - a concrete thing satisfying an interface at a seam
- **Leverage** - what callers get from depth
- **Locality** - what maintainers get from depth: change, bugs, knowledge concentrated in one place

### Key Principles
- **Deletion test** - imagine deleting it. If complexity vanishes, it was pass-through. If it reappears across N callers, it was earning its keep.
- **The interface is the test surface.** Callers and tests cross the same seam.
- **One adapter = hypothetical seam. Two adapters = real seam.** Don't introduce a seam unless something actually varies across it.

## Prototype

A prototype is **throwaway code that answers a question**.

### Two Branches
- **Logic/State question** - interactive terminal app pushing the state machine through hard cases
- **UI/Design question** - multiple radically different variations on one route, switchable via URL param

### Rules
1. Clearly marked throwaway (name it obviously)
2. One command to run
3. No persistence by default (state in memory)
4. Skip polish (no tests, no error handling beyond runnable)
5. Surface the state after every action
6. Delete or absorb when done, capture the **answer** (ADR, commit message, NOTES.md)
