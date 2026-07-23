---
name: terraform-safety
description: Rules for working with shared Terraform code across multiple environments. Use when modifying .tf files, reviewing Terraform changes, or working with shared infrastructure code.
---

# Terraform Safety

Rules for working with shared Terraform code across multiple environments.

## Core Principles

- Never modify shared .tf files if it could break another environment
- Environment-specific changes go in tfvars or pre-scripts, not shared code
- If shared code must change, verify it works for ALL environments before pushing
- Use `optional()` types in variables to allow environment differences without breaking others

## Shared vs Environment-Specific

Shared code (tgw/_.tf, Modules/_):

- Runs for ALL environments
- Hardcoded resource references must exist in every environment's tfvars
- Use `try()` or conditionals for resources that may not exist in all environments
- Use `for_each` over variables rather than hardcoding resource names

Environment-specific (environments/<env>/, scripts/pre-script-<env>.sh, backend/):

- Safe to modify per environment
- Pre-scripts can `rm` files or `sed` shared code at plan time
- tfvars control what resources are created via `for_each`

## Pre-Script Pattern

When an environment needs different behavior from shared code:

1. Keep shared .tf files unchanged
2. Use pre-script to exclude files (`rm`) or patch code (`sed`) at runtime
3. Document why each exclusion exists with inline comments

## Before Committing

- Run `git diff origin/main --stat` and verify only expected files changed
- Any shared .tf file in the diff = potential production impact
- Check variable renames won't break other environments' tfvars
- Check module renames won't break Terraform state in other environments
