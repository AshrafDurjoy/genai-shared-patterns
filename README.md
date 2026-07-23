# genai-shared-patterns

**Production-tested GenAI engineering patterns from a regulated enterprise. Not toy demos.**

[![GitHub stars](https://img.shields.io/github/stars/AshrafDurjoy/genai-shared-patterns?style=social)](https://github.com/AshrafDurjoy/genai-shared-patterns/stargazers)
[![License: MIT](https://img.shields.io/badge/License-MIT-blue.svg)](LICENSE)
[![PRs Welcome](https://img.shields.io/badge/PRs-welcome-brightgreen.svg)](CONTRIBUTING.md)
[![Tool Agnostic](https://img.shields.io/badge/works%20with-any%20AI%20tool-purple.svg)](#compatible-tools)

---

## Why This Exists

Most AI coding setups are fragile prompt files that break the moment you leave a demo environment. This repo contains the guardrails, skills, and orchestration patterns that actually survive in regulated financial services. 56 skills. 8 always-on steering rules. Battle-hardened by daily use across 200+ infrastructure repos.

---

## Quick Start (60 seconds)

Copy one file into your project root. Instant improvement.

```bash
# Clone
git clone https://github.com/AshrafDurjoy/genai-shared-patterns.git

# Copy the core steering rules to your AI tool's config
cp genai-shared-patterns/steering/core-rules.md <your-config-dir>/steering/

# Or just grab one skill to try immediately
cp -r genai-shared-patterns/skills/verify/ <your-config-dir>/skills/
```

Where `<your-config-dir>` is wherever your tool reads instructions from (`~/.claude/`, `~/.cursor/`, `.kiro/`, project root, etc.).

That single `verify` skill gives your AI agent domain-specific verification (Terraform fmt+validate, Python lint, TypeScript build) that runs automatically after every code change. No more "looks good to me" from an agent that never checked.

**Template variables** make it yours instantly:
```
{{CONFIG_DIR}}   -> your config directory
{{WORKSPACE}}    -> your workspace root
{{ORG}}          -> your GitHub org
```

Find-and-replace these three values and the entire system adapts to your environment.

---

## Architecture

```
genai-shared-patterns/
|
|-- steering/              # 8 always-on rules (guardrails that never sleep)
|   |-- core-rules.md         # Safety, scope, tool selection, git conventions
|   |-- instincts.md          # Pattern-matched fast decisions (no deliberation)
|   |-- multi-agent-orchestration.md
|   |-- coding-guidelines.md
|   |-- aws-rules.md
|   |-- file-access.md
|   |-- shared-memory.md
|   +-- evolution-inbox.md
|
|-- skills/                # 56 reactive skills (fire on trigger, unload after)
|   |-- fleet-orchestrator/    # 10+ parallel agents with dependency resolution
|   |-- loop-engineering/      # Iterate-until-done with verification gates
|   |-- compounding-engineering/  # Corrections auto-promote to permanent rules
|   |-- hermes-multiagent/     # 16-agent team (coder, reviewer, debugger, etc.)
|   |-- dream-consolidation/   # Self-evolution: learn, archive, promote
|   +-- ... (56 total)
|
|-- agents/                # 13 pre-built agent personas
|   |-- architect.json
|   |-- engineer.json
|   |-- security-reviewer.json
|   +-- ... (13 total)
|
|-- powers/                # 8 domain power packs (deep expertise bundles)
|   |-- cloud-architect/       # 30+ AWS/cloud sub-skills
|   |-- pydanticai/
|   |-- servicenow-sdk/
|   +-- ... (8 total)
|
|-- scripts/               # Automation (self-update, self-evolve, worktree agents)
|-- docs/adr/              # Architecture Decision Records
|-- settings/              # MCP server configuration templates
+-- RUNBOOKS.md            # Operational procedures
```

---

## Skills Reference

### Orchestration and Meta-Skills

| Skill | What it does |
|-------|-------------|
| `fleet-orchestrator` | Coordinate 10+ parallel agents with task queues, wave dispatch, and conflict resolution |
| `loop-engineering` | Iterate until a goal passes verification, with hard caps and drift detection |
| `agent-team` | Multi-perspective collaboration where agents challenge each other |
| `hermes-multiagent` | 16-role agent team (planner, coder, tester, reviewer, debugger, and more) |
| `harness` | Agent design patterns, orchestrator templates, QA agent guides |
| `compounding-engineering` | Every correction auto-compounds into permanent improvement |
| `dream-consolidation` | Self-evolution: accumulate learnings, promote to rules at threshold |
| `self-evolve` | Web research + internal health check + actionable synthesis |
| `batch-operations` | Coordinate multi-file transformations via subagents |
| `handoff` | Compact context into a handoff document for another agent |

### Development

| Skill | What it does |
|-------|-------------|
| `development` | Unified diagnosis, TDD, simplification, architecture improvement, prototyping |
| `tdd` | Test-driven development with deep modules, mocking patterns, refactoring guides |
| `prototype` | Rapid prototyping for UI and logic with working code |
| `coding-guidelines` | Language-specific style enforcement with examples |
| `diagnose` | Root cause analysis before fixing (never blind-edit) |
| `simplify` | Parallel review agents for post-implementation quality passes |
| `improve-architecture` | Interface design, deepening, language improvements |
| `blast-radius` | Assess impact before making changes |

### Review and Verification

| Skill | What it does |
|-------|-------------|
| `verify` | Domain-specific verification (Terraform, Python, TypeScript, Go, shell, infra) |
| `review` | Code review with security awareness |
| `pr-review` | Pull request review with plan analysis |
| `deep-review` | Multi-agent thorough review for critical changes |
| `code-review` | Focused code quality review |
| `security-review` | Security-focused audit with OWASP and supply chain checks |

### Planning and Documentation

| Skill | What it does |
|-------|-------------|
| `planning` | PRDs, issue breakdown, session goals, triage |
| `to-prd` | Convert ideas into structured Product Requirement Documents |
| `to-issues` | Break PRDs into actionable Jira/GitHub issues |
| `triage` | Prioritize and categorize incoming work |
| `documentation` | Generate or improve docs, READMEs, ADRs |
| `grill-with-docs` | Stress-test designs against the domain model |
| `grill-me` | Challenge your thinking before you build |
| `presentation-builder` | Full slide decks with scripts, timing, and speaker notes |

### Infrastructure and Cloud

| Skill | What it does |
|-------|-------------|
| `terraform` | Diagnose-first Terraform guidance (modules, tests, CI, state) |
| `terraform-patterns` | Code patterns, module patterns, state management, security compliance |
| `terraform-safety` | Pre-apply safety checks and blast radius assessment |
| `terraform-ci` | CI/CD workflow patterns for Terraform |
| `aws-cdk-development` | CDK patterns and development workflow |
| `aws-serverless-eda` | Serverless and event-driven architecture (Lambda, API GW, DynamoDB, Step Functions) |
| `aws-agentic-ai` | Bedrock AgentCore for deploying AI agents at scale |
| `aws-cost-operations` | Cost analysis, CloudWatch alarms, operational patterns |
| `aws-troubleshoot` | AWS debugging and issue resolution |
| `aws-mcp-setup` | MCP server configuration for AWS tools |
| `k8s-ops` | Kubernetes operations and troubleshooting |
| `tgw-networking` | Transit Gateway and Cloud WAN patterns |
| `incident-response` | Structured triage and resolution workflow |

### Workflow and Communication

| Skill | What it does |
|-------|-------------|
| `commit-message` | Conventional commits from staged changes |
| `github-actions` | CI/CD workflow patterns for GitHub Actions |
| `teach` | Teach concepts interactively within the workspace |
| `btw` | Quick side-questions without polluting main context |
| `zoom-out` | Step back and see the bigger picture |
| `caveman` | Explain complex things simply |
| `goal` | Define and track verifiable objectives |
| `knowledge-lint` | Health check for your knowledge base |
| `repo-architect` | Auto-generate CONTEXT.md from repo structure |
| `team-performance` | Pull delivery data for evidence-based reviews |
| `write-a-skill` | Create new skills with proper structure and progressive disclosure |

---

## What Makes This Different

- **From a regulated environment.** These patterns survive compliance reviews, not just hackathons. Real file access controls, real secret safety, real scope enforcement. If your agent can `rm -rf /` or echo credentials, your setup is a liability.

- **Self-improving.** The compounding engineering + dream consolidation loop means mistakes become permanent corrections. The system gets better every session without manual rule-writing.

- **Multi-agent orchestration at scale.** Fleet orchestrator handles 10+ parallel agents with dependency graphs, conflict resolution, and wave-based dispatch. Not a prompt that says "be thorough."

- **Tool-agnostic by design.** Template variables and standard markdown mean this works with any AI coding assistant. No vendor lock-in. Switch tools tomorrow, keep your patterns forever.

---

## Compatible Tools

This repo works with any AI coding tool that reads markdown instructions:

| Tool | How to use |
|------|-----------|
| **Kiro CLI** | Drop files into `~/.kiro/` |
| **Claude Code** | Use as CLAUDE.md or project instructions |
| **Cursor** | Add to `.cursor/rules/` directory |
| **GitHub Copilot** | Use as `.github/copilot-instructions.md` |
| **Gemini CLI** | Reference in GEMINI.md or system instructions |
| **Windsurf** | Add to `.windsurfrules` |
| **Aider** | Reference in `.aider.conf.yml` conventions |
| **Any MCP-compatible tool** | Use the `settings/mcp.json` template |

---

## Power Packs

Deep expertise bundles that go beyond single skills:

| Power Pack | Coverage |
|-----------|----------|
| `cloud-architect` | 30+ sub-skills: AWS SAM, Step Functions, Graviton migration, observability, Terraform, and more |
| `pydanticai` | PydanticAI framework patterns with MCP integration |
| `servicenow-sdk` | ServiceNow development with multi-provider support |
| `design-system-scaffold` | Component library scaffolding with design tokens |
| `iam-policy-autopilot` | Least-privilege IAM policy generation from access patterns |
| `aws-lambda-durable-functions` | Durable execution patterns for Lambda |
| `ltm-power` | Long-term and short-term memory for persistent agent context |
| `aws-cost-optimization` | Cost analysis and optimization recommendations |

---

## Agent Personas

Pre-configured agent identities for different workflows:

| Agent | Role |
|-------|------|
| `architect` | System design and technical decisions |
| `engineer` | Implementation and delivery |
| `engineering-manager` | Sprint health, delivery metrics, coordination |
| `security-reviewer` | Security audit and compliance |
| `pr-reviewer` | Pull request analysis and approval |
| `infra-guardian` | Infrastructure safety and blast radius |
| `debugger` | Root cause analysis and fix |
| `researcher` | Investigation and options analysis |
| `product-manager` | Requirements and prioritization |
| `ci-workflow-agent` | Pipeline design and troubleshooting |
| `iac` | Infrastructure as Code specialist |
| `default` | General-purpose with full skill access |
| `anthropic-skills` | Anthropic-native skill format |

---

## Contributing

Contributions are welcome. The bar: patterns must be production-tested, not theoretical.

1. Fork the repo
2. Create a branch (`git checkout -b add-skill-name`)
3. Add your skill following the structure in `skills/write-a-skill/SKILL.md`
4. Test it in at least one real project
5. Open a PR with a description of what it does and where you used it

Good contributions:
- New skills with clear triggers and structured output
- Power packs for frameworks or platforms not yet covered
- Improvements to existing skills based on real usage
- Bug fixes or edge cases you hit in production

---

## License

MIT. Use it, fork it, adapt it. Attribution appreciated but not required.

---

If this repo saves you from one hallucinated `rm -rf` or one unverified Terraform apply, it paid for itself.

**Star this repo** to bookmark it, and watch for updates as new skills land weekly.

[![Star History Chart](https://api.star-history.com/svg?repos=AshrafDurjoy/genai-shared-patterns&type=Date)](https://star-history.com/#AshrafDurjoy/genai-shared-patterns&Date)
