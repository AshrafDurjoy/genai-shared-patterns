---
name: terraform-ci
description: Patterns for running Terraform in remote CI (GitHub Actions). Use when working with Terraform pipelines, state management, or CI/CD workflows.
---

# Terraform CI/CD

Patterns for running Terraform in remote CI (GitHub Actions).

## State Management

- S3 backend with `use_lockfile = true` (native S3 locking, no DynamoDB)
- Lock file (`*.tflock`) exists only during active operations, auto-deleted on completion
- If a run is cancelled mid-operation, lock may be orphaned — delete from S3
- Backend config per environment: `backend/backend_<env>`

## Plan/Apply Workflow

```bash
# Init with environment-specific backend
terraform init -input=false -backend-config="../backend/backend_$ENV"

# Plan with all var files from environment directory
for f in ../environments/$ENV/*.json; do VARFILE+=" -var-file=$f"; done
terraform plan -input=false $VARFILE

# Apply (auto-approve in CI after plan review)
terraform apply -auto-approve -input=false $VARFILE
```

## Staged Applies

When creating many interdependent resources:

1. Use `-target` to apply subsets in order
2. TGWs first → then peering → then route tables → then routes
3. Example: `-target=aws_ec2_transit_gateway.dublin -target=aws_ec2_transit_gateway.london`

## Common Failures

| Error                      | Cause                                                 | Fix                                                                     |
| -------------------------- | ----------------------------------------------------- | ----------------------------------------------------------------------- |
| Invalid index on empty map | Hardcoded key lookup like `var.x["key"]` on empty map | Use `try(var.x["key"].field, "default")` or exclude file via pre-script |
| State lock timeout         | Previous run cancelled or crashed                     | Delete `.tflock` from S3 bucket                                         |
| Provider version mismatch  | Loose constraint like `>6.0.0`                        | Pin exact version: `"6.30.0"`                                           |
| Data source read failure   | Resource doesn't exist yet                            | Exclude file until dependency is created                                |

## Refresh Behaviour

- `-refresh=false` skips reading current state from AWS — faster for empty state or known-good state
- Use when recreating from scratch (nothing to refresh against)
- Don't use when state might be stale (drift detection needed)

## Environment Isolation

- Each environment has its own state file (separate S3 key or bucket)
- Workflow `env` input selects: backend config, tfvars directory, pre-script
- Never run production workflow from a branch with incompatible shared code
