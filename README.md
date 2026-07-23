<p align="center">
  <a href="https://github.com/AshrafDurjoy/genai-shared-patterns/stargazers"><img src="https://img.shields.io/github/stars/AshrafDurjoy/genai-shared-patterns?style=flat-square&color=yellow" alt="Stars"></a>
  <img src="https://img.shields.io/badge/last%20updated-2026--07--23-blue?style=flat-square" alt="Last Updated">
  <img src="https://img.shields.io/badge/patterns-85%2B-brightgreen?style=flat-square" alt="Patterns">
  <a href="https://github.com/AshrafDurjoy/genai-shared-patterns/pulls"><img src="https://img.shields.io/badge/PRs-welcome-brightgreen?style=flat-square" alt="PRs Welcome"></a>
  <a href="LICENSE"><img src="https://img.shields.io/badge/license-MIT-blue?style=flat-square" alt="License"></a>
</p>

<h3 align="center"><strong>85+ production-grade patterns for AI coding agents. Battle-tested in regulated financial services. Works with any tool.</strong></h3>

<p align="center">
  <a href="#steering-rules">Steering</a> |
  <a href="#skills">Skills</a> |
  <a href="#agent-personas">Agents</a> |
  <a href="#power-packs">Power Packs</a> |
  <a href="#quick-start">Quick Start</a> |
  <a href="#compatibility">Compatibility</a>
</p>

---

> Star this repo to get notified when new patterns drop.

---

## What Makes This Different

| Point | Detail |
|-------|--------|
| Production-tested in regulated finance | Not theoretical. Used daily managing 200+ AWS accounts under FCA oversight. |
| Tool-agnostic with template variables | Swap `{{CONFIG_DIR}}`, `{{WORKSPACE}}`, `{{ORG}}` and it works in any agent. Zero vendor lock-in. |
| Composable, not monolithic | Each skill is one file. Combine them. Override them. Delete what you do not need. |
| Self-improving by design | Corrections auto-capture into permanent rules. The system gets better every session. |

---

## Quick Start

```bash
git clone https://github.com/AshrafDurjoy/genai-shared-patterns.git
cd genai-shared-patterns
```

Then drop patterns into your tool:

| Tool | Command |
|------|---------|
| Claude Code | `cp steering/core-rules.md CLAUDE.md` |
| Cursor | `mkdir -p .cursor/rules && cp steering/core-rules.md .cursor/rules/` |
| GitHub Copilot | `cp steering/core-rules.md .github/copilot-instructions.md` |
| Codex CLI | `cp steering/core-rules.md AGENTS.md` |
| Kiro CLI | `./install.sh` (symlinks everything into `~/.kiro/`) |
| Any other tool | Copy the markdown files wherever your tool reads instructions |

Customise with three find-and-replace:

| Variable | Replace with |
|----------|-------------|
| `{{CONFIG_DIR}}` | Your agent config directory (`~/.claude/`, `~/.cursor/`, `~/.kiro/`) |
| `{{WORKSPACE}}` | Your workspace root (`~/repos/`, `~/projects/`) |
| `{{ORG}}` | Your GitHub org or team name |

---

## Steering Rules

8 always-on rules that apply to every conversation. This is the foundation. Everything else builds on top.

| Rule | What it enforces |
|------|-----------------|
| `core-rules.md` | Environment, scope, safety, tool selection, git naming, verification hooks, context budget |
| `instincts.md` | Fast-path decisions: file mentioned = read it, error pasted = diagnose it, correction = accept it |
| `aws-rules.md` | AWS guidance, secret safety (never echo secrets), IaC over CLI, Well-Architected |
| `coding-guidelines.md` | Code style, short sentences, tables over prose, no em dashes |
| `multi-agent-orchestration.md` | Max 4 subagents parallel, no inter-agent comms, results flow up only |
| `file-access.md` | Filesystem boundaries: what the agent can read, write, and what is forbidden |
| `shared-memory.md` | Knowledge graph patterns, memory persistence, cross-session context |
| `evolution-inbox.md` | Self-evolution findings check on session start |

---

## Skills

56 skills that activate on trigger phrases. Each is one markdown file. Drop it in, it works.

### Orchestration (6)

| Skill | What it does |
|-------|-------------|
| `fleet-orchestrator` | Coordinate 10+ work items through batched waves of subagents with dependency resolution |
| `loop-engineering` | Iterate with verification gates until a goal passes, with hard caps on attempts |
| `dream-consolidation` | Promote accumulated learnings into permanent rules via approval gate |
| `self-evolve` | Research new AI agent patterns from blogs, GitHub trending, and community |
| `compounding-engineering` | Auto-capture every correction so the same mistake never happens twice |
| `btw` | Quick side-questions via subagent without polluting main context |

### Development (11)

| Skill | What it does |
|-------|-------------|
| `development` | Unified: diagnosis, TDD, simplification, architecture improvement, prototyping |
| `verify` | Domain-specific verification after code changes (Terraform, Python, Go, shell, CI) |
| `tdd` | Red-green-refactor cycle with vertical slices and behaviour-focused tests |
| `prototype` | Throwaway code that answers a design question. Clearly marked disposable. |
| `diagnose` | Build a feedback loop for hard bugs. Generate hypotheses. Instrument one variable at a time. |
| `improve-architecture` | Find shallow modules, apply deletion test, propose deepening |
| `simplify` | Parallel review agents checking for unnecessary complexity |
| `coding-guidelines` | Enforce team coding standards |
| `commit-message` | Generate conventional commits from staged changes |
| `batch-operations` | Multi-file transformations delegated to subagents |
| `goal` | Lock session to a single goal. Track progress. Flag drift. |

### Review (6)

| Skill | What it does |
|-------|-------------|
| `review` | Unified code, security, and PR review with severity markers |
| `code-review` | Checklist-based review: security, correctness, performance, reliability |
| `deep-review` | Multi-agent adversarial review: security + IaC + researcher in parallel |
| `pr-review` | Full PR workflow via gh CLI: fetch, diff, checks, submit inline comments |
| `security-review` | OWASP Top 10, CIS Benchmarks, NIST 800-53 audit |
| `blast-radius` | Terraform impact analysis across all environments before apply |

### Planning and Documentation (9)

| Skill | What it does |
|-------|-------------|
| `planning` | PRDs, issue breakdown, session goals, triage |
| `grill-with-docs` | Stress-test designs against CONTEXT.md and the domain model |
| `grill-me` | Challenge assumptions with one question at a time |
| `to-prd` | Synthesise conversation into a structured PRD |
| `to-issues` | Break plans into vertical slice tickets, each independently demoable |
| `documentation` | Generate or improve docs for code, APIs, architecture, processes |
| `repo-architect` | Auto-generate CONTEXT.md from repo structure and git history |
| `knowledge-lint` | Health check for CONTEXT files, cross-references, and staleness |
| `write-a-skill` | Create new skills with proper structure, triggers, and constraints |

### Infrastructure (10)

| Skill | What it does |
|-------|-------------|
| `terraform` | Diagnose-first guidance for Terraform/OpenTofu with failure mode routing |
| `terraform-patterns` | Deep reference: modules, for_each, moved blocks, state management, testing |
| `terraform-ci` | CI/CD patterns for plan/apply, staged deploys, environment backends |
| `terraform-safety` | Shared code safety: pre-scripts, environment overrides, destroy detection |
| `aws-troubleshoot` | AWS resource debugging and incident triage |
| `aws-cost-operations` | Cost analysis, CloudWatch alarms, operations patterns |
| `aws-cdk-development` | CDK patterns, construct design, testing strategies |
| `aws-mcp-setup` | Configure AWS MCP Server for sandboxed execution |
| `aws-serverless-eda` | Serverless and event-driven architecture patterns |
| `aws-agentic-ai` | Bedrock AgentCore: deploy, register, discover, evaluate AI agents at scale |

### Workflow (8)

| Skill | What it does |
|-------|-------------|
| `agent-team` | Multi-agent collaboration: agents build on each other's findings |
| `hermes-multiagent` | 16 structured role definitions (reviewer, coder, planner, fixer, etc.) |
| `harness` | Skill testing framework, orchestrator templates, QA agent guides |
| `handoff` | Compact conversation into a handoff document for the next session |
| `triage` | Route issues through states: needs-triage, needs-info, ready-for-agent, wontfix |
| `incident-response` | Structured incident triage and resolution |
| `teach` | Adaptive teaching: assess level, choose method, deliver in layers |
| `presentation-builder` | Generate slide decks (PPTX), speaker scripts, and handouts |

### Other (6)

| Skill | What it does |
|-------|-------------|
| `team-performance` | Pull delivery data from issue trackers and source control for reviews |
| `github-actions` | Patterns for GitHub Actions in infrastructure repos |
| `k8s-ops` | Kubernetes operations, pod debugging, deployment management |
| `tgw-networking` | Transit Gateway route tables, peering, VPC attachments |
| `caveman` | Minimal-token mode: drop articles, fragments OK, stay terse |
| `zoom-out` | Step back one layer of abstraction and reassess |

---

## Agent Personas

13 specialist modes. Each is a JSON config with a system prompt, tool restrictions, and focus area.

| Agent | Role | Best for |
|-------|------|----------|
| `kiro_default` | General-purpose orchestrator with full skill access | Daily work, multi-step tasks |
| `architect` | System design, ADRs, cloud patterns, scalability | Architecture decisions |
| `debugger` | Root cause analysis, hypothesis generation | Hard bugs, performance issues |
| `engineer` | Implementation with quality standards | Feature development |
| `security-reviewer` | Vulnerability assessment, CIS compliance | Security audits |
| `pr-reviewer` | PR review with inline comments via gh CLI | Code review |
| `iac` | Infrastructure-as-code specialist | Terraform, CloudFormation |
| `infra-guardian` | Blast radius, state safety, cross-environment impact | Risky infrastructure changes |
| `researcher` | Investigation, option analysis, evidence gathering | Technology evaluation |
| `product-manager` | Requirements, user stories, acceptance criteria | Planning, prioritisation |
| `engineering-manager` | Delivery metrics, sprint health, team performance | Reporting, calibration |
| `ci-workflow-agent` | GitHub Actions, pipeline debugging, workflow YAML | CI/CD issues |
| `anthropic-skills` | Anthropic's official skill library | Document generation, design |

---

## Power Packs

8 self-contained domain bundles in `powers/`. Each has its own steering rules, docs, and examples.

| Pack | Domain | What's inside |
|------|--------|--------------|
| `cloud-architect` | Multi-cloud | Terraform, AWS, observability, step functions, migration patterns |
| `aws-cost-optimization` | FinOps | Cost analysis, savings recommendations, right-sizing |
| `aws-lambda-durable-functions` | Durable execution | Long-running Lambda workflows with checkpointing |
| `iam-policy-autopilot` | Least privilege | Auto-generate minimal IAM policies from observed behaviour |
| `pydanticai` | Agent framework | PydanticAI patterns: chatbots, tool-calling, evals, multi-agent |
| `servicenow-sdk` | ITSM | ServiceNow SDK patterns for multiple AI tools |
| `design-system-scaffold` | UI components | shadcn/ui, Tailwind, accessibility, component library |
| `ltm-power` | Memory | Long-term and short-term memory, capture policies, recall |

---

## Compatibility

Works with any AI coding tool that reads markdown.

| Tool | Config location | Status |
|------|----------------|--------|
| Claude Code | `CLAUDE.md` or `.claude/` | Tested |
| Cursor | `.cursor/rules/` | Tested |
| GitHub Copilot | `.github/copilot-instructions.md` | Tested |
| Gemini CLI | `GEMINI.md` | Tested |
| Kiro CLI | `~/.kiro/` | Tested |
| Windsurf | `.windsurfrules` | Tested |
| Aider | `.aider.conf.yml` | Tested |
| Codex CLI | `AGENTS.md` | Tested |

Full details in [COMPATIBILITY.md](COMPATIBILITY.md).

---

## Contributing

See [CONTRIBUTING.md](CONTRIBUTING.md). The bar: if you have not used it in real work for at least a week, it is not ready.

---

## Changelog

See [CHANGELOG.md](CHANGELOG.md).

---

<a href="https://star-history.com/#AshrafDurjoy/genai-shared-patterns&Date">
 <picture>
   <source media="(prefers-color-scheme: dark)" srcset="https://api.star-history.com/svg?repos=AshrafDurjoy/genai-shared-patterns&type=Date&theme=dark" />
   <source media="(prefers-color-scheme: light)" srcset="https://api.star-history.com/svg?repos=AshrafDurjoy/genai-shared-patterns&type=Date" />
   <img alt="Star History Chart" src="https://api.star-history.com/svg?repos=AshrafDurjoy/genai-shared-patterns&type=Date" />
 </picture>
</a>
