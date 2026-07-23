---
name: review
description: "Code review, security review, PR review, and deep multi-agent review. Use when reviewing code changes, diffs, PRs, or performing security audits."
---

# Review

Unified skill for code review, security review, PR review, and deep multi-agent review.

## When to Use

- Reviewing code changes, diffs, or PRs
- Security audits of infrastructure or application code
- Deep review before merging to production
- User shares a PR URL or says "review PR #123"

## Severity Markers

- Blocking - must fix (bugs, security, CI failures)
- Should fix - potential issue or inconsistency
- Question - needs author clarification
- Suggestion - optional improvement

## Code Review Checklist

### Security
- Input validation, injection risks (SQL, command)
- Hardcoded secrets or credentials
- Overly permissive IAM/permissions
- Auth/authz bypass paths
- Sensitive data in logs/responses

### Correctness
- Edge cases (null, empty, boundary)
- Error handling and propagation
- Race conditions, resource leaks
- Off-by-one errors
- Type safety

### Performance
- N+1 queries, missing pagination
- Unbounded loops/recursion
- Missing caching, large payloads
- Blocking ops in async contexts

### Reliability
- Missing error handling or swallowed exceptions
- No timeouts on network calls
- Missing retries for transient failures

### Infrastructure (Terraform/Workflows)
- SHA pinning for GitHub Actions
- Version jumps causing state issues
- Shared vs environment-specific impact
- CIS benchmarks, encryption at rest/transit

## PR Review Workflow (gh CLI)

```bash
# 1. Fetch PR metadata
gh pr view <number> --repo {{ORG}}/{{REPO}} --json title,body,state,author,baseRefName,headRefName,additions,deletions,changedFiles,files,commits

# 2. Get diff
gh pr diff <number> --repo {{ORG}}/{{REPO}}

# 3. Check CI
gh pr checks <number> --repo {{ORG}}/{{REPO}}

# 4. Submit review with inline comments
gh api repos/{{ORG}}/{{REPO}}/pulls/<number>/reviews --method POST --input -
```

### Submit Review JSON
```json
{
  "commit_id": "<head_sha>",
  "event": "REQUEST_CHANGES|COMMENT|APPROVE",
  "body": "summary",
  "comments": [{"path": "file.py", "line": 42, "body": "**Issue**: ...\n\nFix:\n```python\ncode\n```"}]
}
```

Decision: Any blocking issue = REQUEST_CHANGES. Only warnings/questions/suggestions = COMMENT. None = APPROVE.

### PR Review Rules
- Always inline comments on specific lines, not summary-only
- One comment per issue
- If CI failing, those errors take priority
- Don't comment on pre-existing issues outside the diff
- If unsure, use question format

## Deep Review (Multi-Agent Pipeline)

For significant changes or pre-merge audits, use multi-phase review:

### Phase 1: Acceptance Check
- Does the change match the ticket/requirement?
- Are acceptance criteria met?
- Is the scope correct (no scope creep)?

### Phase 2: Deep Code Review
Fan out to parallel subagents:
1. **security-reviewer** - vulnerabilities, CIS violations, public exposure
2. **iac** - resource naming, state safety, cross-environment impact
3. **researcher** - blast radius, which environments consume this code

### Phase 3: Refinement
- Deduplicate findings across agents
- Remove false positives and nitpicks that don't matter
- Prioritise by severity

Synthesise into: Critical, High, Medium, Low findings + Verdict

Single-pass reviews are noisy. Multi-phase reviews are shippable.

## Security Frameworks

- OWASP Top 10 (application)
- CIS Benchmarks (infrastructure)
- NIST 800-53 (compliance controls)
- AWS Well-Architected Security Pillar

## Output Format

End every review with:
```
Verdict: Approve | Approve with comments | Request changes
Findings: N critical, M warnings, P suggestions
```
