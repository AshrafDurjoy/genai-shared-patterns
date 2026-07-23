---
name: simplify
description: Simplify complex code, configurations, or architectures. Use when code is overly complex, has unnecessary abstractions, or could be more readable.
---

# Simplify

Reduce complexity while preserving functionality.

## Principles

1. **Remove dead code**: Unreachable branches, unused variables, commented-out code
2. **Flatten nesting**: Extract early returns, reduce indentation levels
3. **Consolidate duplication**: DRY without over-abstracting
4. **Simplify conditionals**: Use guard clauses, ternaries where readable
5. **Reduce abstractions**: Remove layers that don't add value
6. **Use standard library**: Replace custom implementations with built-in equivalents

## Process

1. Read the target code/config
2. Identify complexity sources (nesting, duplication, indirection)
3. Propose simplified version
4. Verify behavior is preserved (same inputs → same outputs)
5. Apply changes

## What NOT to simplify

- Security checks (even if they look redundant)
- Error handling (even if verbose)
- Compliance-required logging
- Performance-critical optimizations with comments explaining why

## Output

Show before/after with:

- Lines removed
- Complexity reduction (nesting levels, cyclomatic complexity)
- Any behavioral differences (should be none)
