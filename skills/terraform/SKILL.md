---
name: terraform
description: "Diagnose-first guidance for Terraform and OpenTofu. Use when writing, reviewing, or debugging .tf files, modules, tests, CI, state ops, or identity churn."
---

# Terraform / OpenTofu

Diagnose-first guidance for Terraform and OpenTofu. Depth lives in references loaded on demand.

## When to Use

- Writing, reviewing, or debugging .tf files, modules, tests, CI, state ops
- Diagnosing: identity churn, secrets, blast radius, CI drift, state corruption
- Shared code safety across multiple environments

## Failure Mode Routing

| Category | Symptoms | Reference |
|----------|----------|-----------|
| Identity churn | Resource addresses shift after refactor, missing `moved` blocks | references/code-patterns.md |
| Secret exposure | Secrets in defaults/state/logs | references/security-compliance.md |
| Blast radius | Oversized stacks, shared state | references/state-management.md |
| CI drift | Local plan != CI plan, unpinned versions | references/ci-cd-workflows.md |
| Testing gaps | Plan-only validation of computed values | references/testing-frameworks.md |
| State corruption | Stuck lock, backend migration | references/state-management.md |

## Core Principles

### Module Hierarchy
Resource module, Infrastructure module, Composition. Keep modules small and single-responsibility.

### Naming
- Descriptive resource names (`aws_instance.web_server` not `aws_instance.main`)
- Reserve `this` for genuine singletons only
- Standard files: `main.tf`, `variables.tf`, `outputs.tf`, `versions.tf`

### Count vs For_Each
- Boolean toggle: `count = condition ? 1 : 0`
- Items that may reorder: `for_each = toset(list)`
- Never use list index as long-lived identity

### Version Pinning
- Runtime: `required_version = "~> 1.9"`
- Providers: `version = "~> 5.0"`
- Modules (prod): exact pin `version = "5.1.2"`
- Commit `.terraform.lock.hcl`

### Modern Features Quick Reference
| Feature | Min version |
|---------|-------------|
| `moved` blocks | 1.1+ |
| `optional()` defaults | 1.3+ |
| `import` blocks | 1.5+ |
| Native `terraform test` | 1.6+ |
| Mock providers | 1.7+ |
| `removed` blocks | 1.7+ |
| Cross-variable validation | 1.9+ |
| S3 native lock-file | 1.10+ |
| `write_only` arguments | 1.11+ |

## Safety Rules (Shared Code)

- Never modify shared .tf if it could break another environment
- Environment-specific changes go in tfvars or pre-scripts, not shared code
- Use `try()` or conditionals for resources that may not exist in all environments
- Use `for_each` over variables rather than hardcoding resource names
- Before committing: `git diff origin/main --stat`, any shared .tf = potential prod impact

## CI/CD Patterns

### Plan/Apply Workflow
```bash
terraform init -input=false -backend-config="../backend/backend_$ENV"
for f in ../environments/$ENV/*.json; do VARFILE+=" -var-file=$f"; done
terraform plan -input=false $VARFILE
terraform apply -auto-approve -input=false $VARFILE
```

### Common CI Failures
| Error | Fix |
|-------|-----|
| Invalid index on empty map | `try(var.x["key"].field, "default")` |
| State lock timeout | Delete lock file from backend |
| Provider version mismatch | Pin exact version |
| Data source read failure | Exclude file until dependency exists |

## Blast Radius Analysis

When modifying shared .tf files, determine impact across all environments:

1. Identify changed files (shared code vs env-specific)
2. Find all environments referencing those resources (check tfvars)
3. Assess state impact: creates/modifies/destroys
4. Check for count/for_each index shifts
5. Determine deployment order (test env first)
6. Verify no unexpected destroys in plan

## Security Essentials

```bash
trivy config .    # or checkov -d .
```

- Source secrets from Secrets Manager / write_only (1.11+)
- Never store secrets in variables or .tfvars
- Enforce encryption at rest + TLS
- Use separate SG rule resources (AWS provider v5+)
- `sensitive = true` masks display only, value still in state

## References (loaded on demand)

- references/code-patterns.md - block ordering, count/for_each, moved blocks, versions
- references/module-patterns.md - structure, variable/output contracts
- references/ci-cd-workflows.md - GitHub Actions, GitLab CI, Atlantis
- references/security-compliance.md - trivy/checkov, secrets, compliance
- references/state-management.md - backends, locking, migration, recovery
- references/testing-frameworks.md - native tests, Terratest, mocks
- references/quick-reference.md - cheat sheets, troubleshooting
