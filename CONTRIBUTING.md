# Contributing

This repo gets better when engineers share patterns that work in production.

## Adding a Skill

1. Fork the repo
2. Create `skills/<skill-name>/SKILL.md`
3. Follow the format: frontmatter (name, description), trigger phrases, process steps, constraints
4. Submit a PR with a one-line summary of what the skill does

## Quality Bar

Every contribution must be:
- **Production-tested**: you have used this pattern in real work, not just theorised it
- **Tool-agnostic**: works with any AI tool that reads markdown (no tool-specific APIs in the skill body)
- **Templatized**: uses `{{CONFIG_DIR}}`, `{{WORKSPACE}}`, `{{ORG}}` instead of hardcoded paths
- **Guardrailed**: includes constraints and safety rules, not just happy-path instructions
- **Atomic**: one skill = one task. If it does two things, split it.

## Adding a Steering Rule

Steering rules are always-on. They apply to every conversation. Think carefully before adding one.

1. Add to `steering/<rule-name>.md`
2. Include frontmatter with `inclusion: always` or `inclusion: auto`
3. Keep it under 50 lines. Brevity is a feature.
4. Explain WHY the rule exists (not just what it says)

## Adding a Power Pack

Power packs are self-contained domain bundles. They include their own steering, examples, and documentation.

1. Create `powers/<pack-name>/`
2. Include a `POWER.md` or `README.md` at the root
3. Include `steering/` subdirectory with domain rules
4. Optional: `examples/`, `mcp.json`

## Style Guide

- No em dashes. Use commas, full stops, or restructure.
- Short sentences. Direct. Conversational.
- Tables over prose for reference material.
- One idea per paragraph.

## Review Process

PRs are reviewed for: does it work? Is it generic? Does it include guardrails?
We don't review for: perfect prose, comprehensive coverage, or theoretical correctness.

Ship things that work. Improve them later.
