---
name: github-actions
description: Patterns for GitHub Actions workflows in infrastructure repos. Use when creating, modifying, or debugging GitHub Actions workflows.
---

# GitHub Actions

Patterns for GitHub Actions workflows in infrastructure repos.

## Workflow Types

- **on-pull-open**: Auto-triggers on PR creation/update targeting main. Uses shared workflows. Not suitable for branches that modify shared code differently.
- **on-pull-closed**: Runs on PR merge. Typically triggers apply.
- **manual-terraform-workflow**: Dispatch-based. Supports env, role, cmd (plan/apply/destroy), and optional -target.

## Running from Branches

- Use `-r <branch>` to run workflows from a specific branch without merging
- Useful when branch has environment-specific code that can't merge to main
- Example: `gh workflow run manual-terraform-workflow.yml -r my-branch -f env=lgimpreprod -f cmd=plan`

## Pre-Script Integration

- Workflows reference `pre-script-${{ github.event.inputs.env }}.sh`
- If no pre-script exists for an environment, the step fails
- Shared workflows may handle missing pre-scripts gracefully; inline workflows don't

## Inline vs Shared Workflows

Shared workflows (acf-shared-workflows):

- Less control, opaque internals
- Handles common patterns (upload plan, download plan, terrascan)
- May not support -target or custom timeouts

Inline workflows:

- Full control over terraform commands
- Support -target for staged applies
- Live output via `tee`
- Set explicit timeouts for large applies

## Commit Conventions

- Prefix commits with ticket/branch name: `CF-XXXXX-description: message`
- PR descriptions should explain what changes, why, and production impact
- Add inline code comments explaining non-obvious changes

## Auto-Trigger Considerations

- PRs targeting main trigger auto-plan for production environment
- If your branch modifies shared code incompatibly, auto-trigger will fail
- Options: close PR (apply from branch), add `[skip ci]`, or ignore failures
