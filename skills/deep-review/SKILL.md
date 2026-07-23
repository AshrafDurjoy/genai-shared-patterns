---
name: deep-review
description: Comprehensive multi-agent review that runs security, networking, and compliance checks in parallel using subagents. Use when reviewing Terraform changes, preparing PRs, or auditing infrastructure code.
---

# Deep Review — Parallel Multi-Agent Pipeline

Run a comprehensive review by delegating to specialized subagents in parallel, then synthesizing results.

## Trigger

Use this skill when:
- User says "deep review", "full review", or "review everything"
- Before merging significant Terraform changes
- When auditing infrastructure code
- When preparing changes for production

## Execution Pipeline

### Phase 1: Parallel Fan-Out (use_subagent — all at once)

Spawn these subagents simultaneously:

1. **security-reviewer** — "Review the following Terraform/infrastructure code for security vulnerabilities. Check for: overly permissive IAM, unencrypted resources, public exposure, missing logging, CIS benchmark violations. Provide findings as a severity-ranked table."

2. **iac** — "Validate this Terraform code for: correct resource naming, proper use of variables/locals, state safety (no hardcoded backends), module patterns, provider version constraints, cross-environment impact. Flag any shared code changes that could affect production."

3. **researcher** — "Explore the codebase to understand: which environments consume this shared code, what the blast radius of these changes would be, and whether similar patterns exist elsewhere that should be updated consistently."

### Phase 2: Synthesize Results

After all subagents return, combine into:

```
## Deep Review Results

### Summary
| Agent | Findings | Severity |
|-------|----------|----------|
| Security | ... | Critical/High/Medium/Low |
| IaC Patterns | ... | ... |
| Impact Analysis | ... | ... |

### Critical Issues (must fix)
- ...

### High Priority (should fix)
- ...

### Medium/Low (nice to have)
- ...

### Blast Radius
- Environments affected: [list]
- Shared resources modified: [list]
- Risk level: [Critical/High/Medium/Low]

### Verdict
[✅ Safe to proceed | ⚠️ Needs fixes first | ❌ Do not merge]

### Recommended Actions
1. ...
2. ...
3. ...
```

## Context to Pass to Subagents

Always include in the subagent query:
- The file paths being reviewed
- The diff or content of changes
- Which environment(s) are targeted
- The repo path: {{WORKSPACE}}coreservices-tf-aws-transit-gateway

## Notes

- If reviewing staged git changes, run `git diff --cached` first to get the diff
- If reviewing a PR, use `gh pr diff` to get the changes
- For full repo audit, focus on the `tgw/` directory (shared code) first
