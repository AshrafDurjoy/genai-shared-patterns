---
name: commit-message
description: Generate conventional commit messages from staged changes. Use when the user asks to commit, create a commit message, or stage and commit changes.
---

# Commit Message Generator

Generate structured commit messages from the current git diff.

## Process

1. Run `git diff --cached --stat` to see staged files
2. If nothing staged, run `git diff --stat` to see unstaged changes
3. Run `git diff --cached` (or `git diff`) for the actual content
4. Generate a commit message following conventions below

## Format

```
<type>(<scope>): <subject>

<body>

<footer>
```

### Types

- `feat`: New feature
- `fix`: Bug fix
- `refactor`: Code change that neither fixes a bug nor adds a feature
- `docs`: Documentation only
- `chore`: Build process, CI, dependencies
- `test`: Adding or fixing tests
- `perf`: Performance improvement
- `security`: Security fix or improvement

### Rules

- Subject line: max 72 characters, imperative mood, no period
- Scope: affected module/service/component
- Body: explain WHAT and WHY (not HOW)
- Footer: reference tickets (CF-XXXXX), breaking changes
- If branch name contains a ticket ID, include it in footer

## Example

```
feat(tgw): add route propagation for preprod VPC attachments

Enable automatic route propagation from preprod VPC attachments
to the shared services route table. This allows preprod workloads
to reach shared monitoring and logging infrastructure.

Refs: CF-12345
```
