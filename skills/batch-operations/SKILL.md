---
name: batch-operations
description: Execute the same operation across multiple files, resources, or repositories. Use when the user needs to apply changes in bulk, refactor across files, or run operations at scale.
---

# Batch Operations

Apply consistent changes across multiple targets efficiently.

## Process

1. **Identify targets**: Use glob patterns, grep, or file search to find all affected files
2. **Preview**: Show what will change before executing (dry-run)
3. **Execute**: Apply changes with progress tracking
4. **Verify**: Confirm all changes applied correctly

## Common Patterns

### Multi-file refactoring

- Find all occurrences: `grep -r "pattern" --include="*.py" -l`
- Preview changes before applying
- Apply with consistent formatting
- Verify no broken imports/references

### Cross-repo operations

- Use `gh` CLI to iterate across repos
- Apply same PR template to multiple repos
- Batch merge/close PRs matching criteria

### Terraform bulk changes

- Update provider versions across all modules
- Add required tags to all resources
- Rename variables consistently across environments

## Safety Rules

- Always show a preview/dry-run first
- Confirm with user before executing bulk changes
- Keep a list of what was changed for rollback
- Stop on first error unless user says to continue
