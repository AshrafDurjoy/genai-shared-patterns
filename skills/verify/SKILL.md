---
name: verify
description: "Domain-specific verification patterns. Auto-triggers after implementation to close the feedback loop. Use when code changes need validation beyond 'it compiles'. Covers Terraform, TypeScript, Python, Go, shell, infrastructure, and frontend."
---

# Verify

Close the feedback loop after every change. An agent that can check its own output will iterate until it's right.

## Auto-Review (Risk Classification)

Before executing ANY action, classify its risk level:

| Risk | Examples | Behaviour |
|------|----------|-----------|
| Low | Read file, run linter, edit single file, run tests | Proceed silently |
| Medium | Install deps, modify config, run build scripts, multi-file edit | Proceed, mention what you're doing |
| High | Production deploy, data deletion, force push, security changes, infra modifications | Stop, explain risk, wait for confirmation |

Classification signals:
- File path contains `prod`, `main`, `master`, `live` - bump risk
- Action is irreversible (delete, force, drop, reset --hard) - High
- Action touches auth, secrets, permissions - High
- Blast radius > 5 files or crosses repo boundary - Medium minimum
- First time touching this area of code - bump risk one level

When in doubt, classify one level higher than your instinct says.

## When to Use

- After implementing any code change (auto-trigger)
- When the user says "check this", "does this work", "validate"
- Before presenting a result to the user
- After fixing a bug (confirm the fix AND no regressions)

## Verification Priority

Always use the MOST SPECIFIC method available (try in order, stop at first available):

1. **Domain-specific verifier** (see below)
2. **Test runner** - run existing tests
3. **Type checker** - static analysis
4. **Linter** - style and common errors
5. **Build** - at minimum it compiles
6. **Smoke test** - run the thing manually

## Domain Patterns

### Terraform / OpenTofu
```bash
terraform fmt -check -recursive
terraform validate
terraform plan -out=tfplan        # inspect for unexpected changes
tflint --recursive
```
Pass criteria: plan shows only expected changes, no errors, no warnings from tflint.

### TypeScript / JavaScript
```bash
tsc --noEmit                      # type check
npm test -- --passWithNoTests     # existing tests
npm run lint                      # eslint/biome
```

### Python
```bash
ruff check .                      # fast linter
mypy --strict <changed_files>     # type check
pytest <relevant_test_files> -x   # stop at first failure
```

### Go
```bash
go vet ./...
go test ./... -count=1
golangci-lint run
```

### Shell Scripts
```bash
shellcheck <script>
bash -n <script>                  # syntax check
```

### Infrastructure (AWS)
```bash
aws sts get-caller-identity       # confirm right account
terraform plan                    # dry-run
aws cloudformation validate-template --template-body file://<template>
```

### GitHub Actions / CI
```bash
act -n                            # dry-run locally
actionlint <workflow_file>        # static analysis
```

## Evaluation Harness

For significant features, verify against multiple dimensions:

| Dimension | Check |
|---|---|
| **Correctness** | Tests pass, no regressions |
| **Spec compliance** | Change matches the requirement/ticket exactly |
| **Complexity** | No unnecessary new abstractions or files |
| **Blast radius** | Only expected files changed, no accidental modifications |
| **Conventions** | Follows project steering/CONTEXT.md patterns |

Report as: `pass` or `fail: {specific issue}` per dimension.

If 2+ dimensions fail, the change isn't ready, fix before presenting.
