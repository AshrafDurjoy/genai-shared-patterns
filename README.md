<p align="center">
  <a href="https://github.com/AshrafDurjoy/genai-shared-patterns/stargazers"><img src="https://img.shields.io/github/stars/AshrafDurjoy/genai-shared-patterns?style=flat-square&color=yellow" alt="Stars"></a>
  <img src="https://img.shields.io/badge/last%20updated-2026--07--23-blue?style=flat-square" alt="Last Updated">
  <img src="https://img.shields.io/badge/patterns-85%2B-brightgreen?style=flat-square" alt="Patterns">
  <a href="https://github.com/AshrafDurjoy/genai-shared-patterns/pulls"><img src="https://img.shields.io/badge/PRs-welcome-brightgreen?style=flat-square" alt="PRs Welcome"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square" alt="License"></a>
</p>

<h3 align="center"><strong>85+ battle-tested patterns for AI coding agents, extracted from regulated financial services production use.</strong></h3>

<p align="center">
  <a href="#skills">Skills</a> |
  <a href="#steering-rules">Steering Rules</a> |
  <a href="#agent-personas">Agent Personas</a> |
  <a href="#power-packs">Power Packs</a> |
  <a href="#quick-start-30-seconds">Quick Start</a> |
  <a href="#compatibility">Compatibility</a> |
  <a href="#contributing">Contributing</a>
</p>

---

> If this saves you time configuring your AI agents, consider starring. It helps others find it.

---

## What Is This?

A production-grade collection of skills, steering rules, agent personas, and power packs for AI coding agents. These patterns were built and refined inside a regulated financial services engineering team, not in a sandbox. They work across Claude Code, Cursor, Copilot, Gemini CLI, Kiro CLI, Windsurf, Aider, and Codex CLI with zero lock-in.

---

## What Makes This Different

| Point | Detail |
|-------|--------|
| Production-tested in regulated finance | Not theoretical. These run daily in a team managing 200+ AWS accounts under FCA oversight. |
| Tool-agnostic with template variables | Swap `{{CONFIG_DIR}}`, `{{WORKSPACE}}`, `{{ORG}}` and it works in any agent. Zero vendor lock-in. |
| Skills are composable, not monolithic | Each skill is one file. Combine them. Override them. Delete what you do not need. |
| Self-improving by design | The compounding-engineering and dream-consolidation skills mean the system gets better every session without manual intervention. |

---

## Quick Start (30 seconds)

**Claude Code (CLAUDE.md)**

```bash
curl -o CLAUDE.md https://raw.githubusercontent.com/AshrafDurjoy/genai-shared-patterns/main/starters/CLAUDE.md
```

**Cursor (.cursorrules)**

```bash
curl -o .cursorrules https://raw.githubusercontent.com/AshrafDurjoy/genai-shared-patterns/main/starters/.cursorrules
```

**Any agent (AGENTS.md)**

```bash
curl -o AGENTS.md https://raw.githubusercontent.com/AshrafDurjoy/genai-shared-patterns/main/starters/AGENTS.md
```

Then customise the template variables:

| Variable | Purpose |
|----------|---------|
| `{{CONFIG_DIR}}` | Where your agent config lives (e.g. `~/.claude/`, `~/.kiro/`) |
| `{{WORKSPACE}}` | Your project root (e.g. `~/repos/`) |
| `{{ORG}}` | Your GitHub org or team name |

---

## Table of Contents

- [Skills (56)](#skills)
- [Steering Rules (8)](#steering-rules)
- [Agent Personas (13)](#agent-personas)
- [Power Packs (8)](#power-packs)
- [What Makes This Different](#what-makes-this-different)
- [Compatibility](#compatibility)
- [Contributing](#contributing)
- [Changelog](#changelog)
- [Star History](#star-history)

---

## Skills

56 skills across 6 categories. Each is a standalone file you can drop into any agent's config directory.

### Orchestration

| Skill | What It Does |
|-------|-------------|
| fleet-orchestrator | Coordinate 10+ parallel subagents with dependency resolution, wave dispatch, and conflict detection |
| loop-engineering | Iterative goal execution with verification gates, hard caps, and maker-checker architectures |
| dream-consolidation | Promote repeated learnings into permanent steering rules after threshold validation |
| self-evolve | Research new patterns from official blogs, GitHub trending, and community sources |
| compounding-engineering | Auto-capture every correction so the same mistake never happens twice |
| btw | Handle side questions via subagent without polluting main context |

### Development

| Skill | What It Does |
|-------|-------------|
| development | Unified diagnosis, TDD, architecture improvement, and prototyping workflow |
| verify | Domain-specific verification patterns that go beyond "it compiles" |
| tdd | Red-green-refactor with test-first enforcement and coverage tracking |
| prototype | Throwaway code for design questions, time-boxed with explicit discard |
| diagnose | Hard bug feedback loops with structured hypothesis testing |
| improve-architecture | Deepen modules by identifying coupling, cohesion issues, and missing abstractions |
| simplify | Parallel review agents that catch complexity after multi-file changes |
| coding-guidelines | Style enforcement matched to your team's conventions |
| commit-message | Conventional commits generated from staged changes with ticket prefix |
| batch-operations | Multi-file transforms via subagents with conflict detection |
| goal | Session focus lock that prevents scope drift during long tasks |

### Review

| Skill | What It Does |
|-------|-------------|
| review | Unified code, security, and PR review with configurable depth |
| code-review | Checklist-based review against team standards |
| deep-review | Multi-agent review pipeline where agents challenge each other's findings |
| pr-review | GitHub CLI workflow for approve, request-changes, or comment with plan summaries |
| security-review | OWASP Top 10 and CIS benchmark scanning with severity classification |
| blast-radius | Terraform impact analysis showing what breaks if you change a module |

### Planning and Documentation

| Skill | What It Does |
|-------|-------------|
| planning | PRDs, issue breakdown, triage, and session goals |
| grill-with-docs | Stress-test designs against CONTEXT.md and domain models |
| grill-me | Challenge assumptions with adversarial questions before committing to a direction |
| to-prd | Synthesise conversations and notes into a structured PRD |
| to-issues | Break PRDs into vertical slice Jira/GitHub issues ready to assign |
| documentation | Generate or improve docs for code, APIs, architecture, or processes |
| repo-architect | Auto-generate CONTEXT.md from repo structure, git history, and dependencies |
| knowledge-lint | Health check for CONTEXT files, cross-references, and knowledge graph staleness |
| write-a-skill | Create new skills with proper structure, progressive disclosure, and bundled resources |

### Infrastructure

| Skill | What It Does |
|-------|-------------|
| terraform | Diagnose-first guidance for .tf files, modules, state ops, and identity churn |
| terraform-patterns | Deep reference for for_each, dynamic blocks, moved blocks, and module design |
| terraform-ci | CI workflow patterns for plan, apply, drift detection, and PR comments |
| terraform-safety | Shared code rules preventing dangerous patterns in multi-team repos |
| aws-troubleshoot | Structured AWS debugging with service-specific runbooks |
| aws-cost-operations | Cost analysis, anomaly detection, and optimisation recommendations |
| aws-cdk-development | CDK construct patterns, testing, and deployment pipelines |
| aws-mcp-setup | Configure AWS MCP server for sandboxed agent-to-AWS interaction |
| aws-serverless-eda | Event-driven architecture with Lambda, EventBridge, SQS, Step Functions |
| aws-agentic-ai | AWS Bedrock AgentCore for deploying and managing AI agents at scale |

### Workflow

| Skill | What It Does |
|-------|-------------|
| agent-team | Multi-agent collaboration where agents build on each other's findings |
| hermes-multiagent | 16 role definitions for specialised agent personas in complex tasks |
| harness | Skill testing framework with scenario definitions and pass/fail criteria |
| handoff | Compact session state for seamless continuation in a new context window |
| triage | Route incoming issues to the right skill or escalation path |
| incident-response | Structured incident triage, diagnosis, and resolution workflow |
| teach | Adaptive teaching that adjusts depth based on user's responses |
| presentation-builder | Generate slides with scripts, speaker notes, and timing cues |

### Other

| Skill | What It Does |
|-------|-------------|
| team-performance | Pull delivery data from Jira, GitHub, and Confluence for performance reviews |
| github-actions | Workflow patterns for CI/CD in infrastructure and application repos |
| k8s-ops | Kubernetes operations, debugging, and manifest generation |
| tgw-networking | AWS Transit Gateway and Cloud WAN networking infrastructure patterns |
| caveman | Minimal token mode for when context budget is critically low |
| zoom-out | Abstraction mapping to see the forest when lost in the trees |

---

## Steering Rules

8 rules that apply globally across all skills. They fire on every interaction, not on-demand.

| Rule | What It Enforces |
|------|-----------------|
| core-rules | Environment, file access, writing style, scope, safety, tool selection, git naming |
| instincts | Fast-path decisions that skip deliberation. Pattern-matched, not reasoned. |
| aws-agent-rules | AWS interaction patterns, secret safety, IaC preference |
| evolution-inbox | Self-evolution findings check on session start |
| context-budget | Token conservation: max searches, compression triggers, scope limits |
| verification | Post-implementation build/lint/test enforcement |
| safety-guardrails | Reversibility assessment, secret handling, dependency pinning |
| session-protocol | Start/end behaviours, momentum tracking, correction logging |

---

## Agent Personas

13 pre-configured personas for specialised tasks. Each combines relevant skills with persona-specific instructions.

| Persona | Role | Best For |
|---------|------|----------|
| architect | System design and module boundaries | Architecture decisions, dependency analysis |
| reviewer | Code quality and security | PR reviews, security audits, blast radius |
| debugger | Root cause analysis | Production incidents, hard bugs, performance |
| planner | Requirements and breakdown | PRDs, sprint planning, issue creation |
| teacher | Adaptive explanation | Onboarding, knowledge transfer, mentoring |
| operator | Infrastructure management | Terraform, AWS, Kubernetes operations |
| writer | Documentation and comms | READMEs, ADRs, runbooks, presentations |
| researcher | External knowledge | Technology evaluation, trend analysis |
| fleet-commander | Multi-agent orchestration | Large batch operations, parallel execution |
| guardian | Security and compliance | Regulated environment reviews, audit prep |
| performance-analyst | Delivery metrics | Team reviews, sprint health, calibration |
| incident-commander | Incident management | Outage response, postmortems |
| prototyper | Fast experimentation | Spike solutions, design validation |

---

## Power Packs

8 curated bundles that combine skills, steering rules, and personas for common workflows.

| Pack | Includes | Use Case |
|------|----------|----------|
| terraform-complete | terraform + terraform-patterns + terraform-ci + terraform-safety + blast-radius | Full Terraform workflow from write to apply |
| aws-platform | aws-troubleshoot + aws-cost-operations + aws-cdk-development + aws-mcp-setup | Day-to-day AWS operations |
| review-pipeline | review + deep-review + security-review + simplify | Multi-layer code quality gate |
| planning-suite | planning + grill-with-docs + to-prd + to-issues + documentation | Requirements to tickets pipeline |
| development-flow | development + tdd + verify + commit-message + goal | Feature development end-to-end |
| orchestration-full | fleet-orchestrator + loop-engineering + agent-team + batch-operations | Complex multi-agent coordination |
| evolution-engine | dream-consolidation + self-evolve + compounding-engineering + knowledge-lint | Self-improving agent configuration |
| incident-kit | incident-response + diagnose + aws-troubleshoot + handoff | Production incident response |

---

---

## Compatibility

Works with any AI coding agent that reads markdown instruction files.

| Agent | Config File | Tested |
|-------|------------|--------|
| Claude Code | CLAUDE.md | Yes |
| Cursor | .cursorrules | Yes |
| GitHub Copilot | .github/copilot-instructions.md | Yes |
| Gemini CLI | GEMINI.md | Yes |
| Kiro CLI | .kiro/steering/*.md | Yes |
| Windsurf | .windsurfrules | Yes |
| Aider | .aider.conf.yml | Yes |
| Codex CLI | AGENTS.md | Yes |

Full compatibility notes and migration guides in [COMPATIBILITY.md](COMPATIBILITY.md).

---

## Contributing

Contributions welcome. See [CONTRIBUTING.md](CONTRIBUTING.md) for guidelines.

The bar: patterns must be tested in real work, not hypothetical. If you have not used it for at least a week, it is not ready.

---

## Changelog

See [CHANGELOG.md](CHANGELOG.md) for version history and new pattern additions.

---

## Star History

<a href="https://star-history.com/#AshrafDurjoy/genai-shared-patterns&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=AshrafDurjoy/genai-shared-patterns&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=AshrafDurjoy/genai-shared-patterns&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=AshrafDurjoy/genai-shared-patterns&type=Date" />
 </picture>
</a>

---

<p align="center"><strong>Star this repo to get notified when new patterns drop.</strong></p>
