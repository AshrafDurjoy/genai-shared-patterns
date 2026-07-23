---
name: terraform-blast-radius
description: Analyze the blast radius of Terraform changes across environments. Use when modifying shared .tf files to understand which environments and resources are affected.
---

# Terraform Blast Radius Analysis

Determine the full impact of Terraform changes across all environments.

## Trigger

Use when:
- Modifying files in `tgw/` (shared code)
- Modifying `Modules/` (shared modules)
- Before applying changes to production
- User asks "what will this affect?" or "blast radius"

## Execution Pipeline

### Phase 1: Parallel Research (use_subagent)

Spawn simultaneously:

1. **researcher** — "In the repo at {{WORKSPACE}}coreservices-tf-aws-transit-gateway, find all environment tfvars files that reference or would be affected by changes to [CHANGED_FILES]. Check environments/ directory for all .tfvars.json files. List which environments use the modified resources."

2. **iac** — "Analyze these Terraform changes for state impact: [DIFF]. Will this cause resource recreation, modification in-place, or destruction? What's the risk to existing infrastructure? Check for count/for_each changes that could cause index shifts."

### Phase 2: Synthesize

```
## Blast Radius Report

### Changed Files
- [list of modified .tf files]

### Environments Affected
| Environment | Risk Level | Resources Impacted |
|-------------|-----------|-------------------|
| production | Critical/High/Medium/Low | ... |
| lgimpreprod | ... | ... |

### State Impact
- Resources to be created: X
- Resources to be modified: X
- Resources to be destroyed: X ⚠️

### Dependency Chain
[Which resources depend on the changed resources]

### Recommended Deployment Order
1. lgimpreprod (test first)
2. production (after validation)

### Safety Checks Before Apply
- [ ] Plan reviewed for unexpected destroys
- [ ] No index shifts in count/for_each
- [ ] State file not locked
- [ ] Peer environments notified
```
