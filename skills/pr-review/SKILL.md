---
name: pr-review
description: Default rule for reviewing GitHub Pull Requests. Use when the user shares PR links or asks to review PRs.
---

# PR Review Default Rule

When the user shares GitHub PR links, automatically perform the following:

## Context

- Default working directory for repos: `{{WORKSPACE}}`
- Always use `gh` CLI for PR operations (never browser)
- For enterprise repos, the full org path is in the URL — extract repo from it

## Steps

1. **Fetch PR details** using `gh pr view` with JSON output (title, body, state, author, files, additions, deletions, reviews, baseRefName, headRefName)
2. **Fetch the diff** using `gh pr diff` or `gh api` to review actual code changes
3. **Review** each PR for:
   - Production safety — will shared code changes break other environments?
   - Security concerns (hardcoded secrets, overly permissive permissions, unsafe patterns)
   - Best practices (SHA pinning for actions, least privilege, proper error handling)
   - Breaking changes or regressions
   - Terraform/IaC specific: provider version constraints, resource naming, state management, shared vs env-specific
4. **Summarize** each PR in a table format:
   - Repo name, PR number, title
   - Author, state, reviewers/approvals
   - Files changed, additions/deletions
   - Key changes (bullet points)
5. **Check** and flag:
   - ⚠️ Any shared .tf file modifications (potential production impact)
   - ⚠️ Any unapproved PRs
   - ⚠️ Any merge conflicts
   - ⚠️ Any security issues
   - ✅ Safe to merge confirmation when appropriate
6. **Provide overall verdict** — a consolidated recommendation

## Output Format

For each PR provide:
- A summary table with key metadata
- A brief description of what changed
- An assessment (✅ Clean / ⚠️ Needs attention / ❌ Issues found)

End with an overall verdict across all PRs.
