---
name: code-review
description: Systematic code review for any language. Use when reviewing code changes, diffs, or asking about code quality. Checks for security, performance, correctness, and maintainability.
---

# Code Review

Systematic code review covering security, performance, correctness, and maintainability.

## Review Checklist

### Security

- Input validation and sanitization
- SQL injection / command injection risks
- Hardcoded secrets or credentials
- Overly permissive permissions (IAM, file, network)
- Authentication/authorization bypass paths
- Sensitive data exposure in logs or responses

### Performance

- N+1 queries or unnecessary database calls
- Missing pagination for large datasets
- Unbounded loops or recursion
- Missing caching opportunities
- Large payload sizes without compression
- Blocking operations in async contexts

### Correctness

- Edge cases (null, empty, boundary values)
- Error handling (catch-all vs specific, error propagation)
- Race conditions in concurrent code
- Resource leaks (connections, file handles, memory)
- Off-by-one errors
- Type safety violations

### Maintainability

- Function/method length (>50 lines = flag)
- Cyclomatic complexity (>10 = flag)
- Dead code or unreachable branches
- Missing or misleading comments
- Inconsistent naming conventions
- Tight coupling between modules

## Output Format

For each issue found:

- **Severity**: 🔴 Critical / 🟡 Warning / 🔵 Suggestion
- **Location**: File and line reference
- **Issue**: What's wrong
- **Fix**: Recommended change

End with a summary verdict: ✅ Approve / ⚠️ Approve with comments / ❌ Request changes
