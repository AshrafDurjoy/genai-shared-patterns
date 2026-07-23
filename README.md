# genai-shared-patterns

Shared, reusable patterns for **GenAI-assisted engineering** across the organisation. Tool-agnostic: works with Kiro CLI, Claude Code, Cursor, Copilot, Gemini CLI, Windsurf, Aider, or any tool that reads markdown instructions.

Whether you're using AI for simple chat-based assistance or fully autonomous agentic workflows, these patterns give your tool knowledge about engineering standards, guardrails, and optimised workflows. The goal: more leverage from AI, with quality and safety built in.

**For everyone.** Not tied to one team or one tool. Adopt what's useful, contribute what you've learned, share what works.

---

## What's in this repo?

| Folder | Purpose |
|--------|---------|
| [`skills/`](#skills) | Task-specific patterns (activated when relevant) |
| [`steering/`](#steering) | Always-on rules (applied to every conversation) |
| [`agents/`](#agents) | Specialist AI personas for different review/work modes |
| [`powers/`](#powers) | Pre-built capability packs (AWS, design systems, etc.) |
| [`settings/`](#settings) | MCP server config examples |
| [`scripts/`](#scripts) | Helper automation scripts |

---

## Quick Start

1. Clone this repo
2. Copy or symlink the patterns you want into your tool's config directory
3. Replace template variables with your values (see [Template Variables](#template-variables))

### Template Variables

These placeholders appear throughout the config. Replace them with your team's values:

| Variable | Description | Example |
|----------|-------------|---------|
| `{{CONFIG_DIR}}` | Your AI tool's config directory | `~/.kiro`, `~/.claude`, `~/.cursor` |
| `{{WORKSPACE}}` | Your workspace/repos root | `~/repos`, `~/projects` |
| `{{ORG}}` | Your GitHub/GitLab org name | `my-org` |
| `{{REPO_PREFIX}}` | Common repo naming prefix | `platform-`, `svc-` |
| `{{TICKET_PREFIX}}` | Jira/ticket prefix | `PROJ`, `ENG` |
| `{{REPO}}` | Current repository name | `my-service` |

---

## Skills

Task-specific knowledge activated by trigger phrases. Each skill is a markdown file that teaches the AI how to perform a specific task well, like a runbook for the AI.

### Orchestration and Workflow

| Skill | Purpose |
|-------|---------|
| `fleet-orchestrator` | Coordinate 10+ work items through batched waves of subagents |
| `loop-engineering` | Iterative goal-driven execution with verification gates |
| `dream-consolidation` | Promote learnings into permanent rules via approval gates |
| `self-evolve` | Web research for new patterns, tools, and AI agent trends |
| `compounding-engineering` | Auto-capture corrections so mistakes never repeat |
| `btw` | Quick side-question via subagent without polluting main context |

### Development

| Skill | Purpose |
|-------|---------|
| `development` | Diagnosis, TDD, simplification, architecture improvement, prototyping |
| `verify` | Domain-specific verification patterns (Terraform, Python, Go, shell, CI) |
| `review` | Code review, security review, PR review, multi-agent deep review |
| `planning` | Grilling, PRDs, issue breakdown, session goals, triage |
| `terraform` | Diagnose-first Terraform/OpenTofu guidance with safety rails |
| `teach` | Adaptive teaching with layered delivery and active recall |

### Documentation and Architecture

| Skill | Purpose |
|-------|---------|
| `repo-architect` | Auto-generate CONTEXT.md from repo structure |
| `knowledge-lint` | Health check for CONTEXT files and knowledge graph |
| `presentation-builder` | Build slide decks with scripts, handouts, and demos |

### Pre-existing Skills (from earlier versions)

| Skill | Purpose |
|-------|---------|
| `agent-team` | Multi-agent collaboration and challenge patterns |
| `aws-serverless-eda` | AWS serverless and event-driven architecture |
| `aws-agentic-ai` | AWS Bedrock AgentCore deployment and management |
| `terraform-patterns` | Deep Terraform patterns with references |
| `hermes-multiagent` | Multi-agent role definitions (reviewer, coder, etc.) |
| `harness` | Skill testing, writing guides, and orchestrator templates |
| `triage` | Issue triage workflow |
| `prototype` | Throwaway code to answer design questions |
| `diagnose` | Hard bug diagnosis |
| `improve-architecture` | Architecture improvement with HTML reports |
| `grill-with-docs` | Stress-test designs against CONTEXT.md |
| `tdd` | Test-driven development patterns |
| `aws-cost-operations` | AWS cost and operations patterns |
| `coding-guidelines` | General coding style examples |
| `handoff` | Session handoff documents |
| `simplify` | Parallel review agents for code quality |
| `blast-radius` | Terraform blast radius analysis |
| `aws-troubleshoot` | AWS troubleshooting patterns |
| `aws-mcp-setup` | AWS MCP server configuration |
| `aws-cdk-development` | AWS CDK patterns and best practices |

---

## Steering

Always-on rules applied to every AI conversation. These encode team standards so the AI follows them without being asked.

| File | Purpose |
|------|---------|
| `core-rules.md` | Environment, safety, git naming, verification hooks, context budget |
| `instincts.md` | Fast-path pattern matching (no deliberation needed) |
| `aws-rules.md` | AWS-specific guidance and secret safety |
| `evolution-inbox.md` | Self-evolution findings check on session start |
| `multi-agent-orchestration.md` | Rules for coordinating multiple agents |
| `shared-memory.md` | Knowledge graph and memory patterns |
| `coding-guidelines.md` | Code style conventions |
| `file-access.md` | Filesystem access boundaries |

---

## Agents

Specialist personas for different work modes. These define role, focus, and constraints for specialised AI behaviour.

| Agent | Role |
|-------|------|
| `architect` | System design and architecture decisions |
| `debugger` | Root cause analysis and fix verification |
| `engineer` | Implementation with quality standards |
| `security-reviewer` | Vulnerability assessment and CIS compliance |
| `pr-reviewer` | Pull request review with inline comments |
| `infra-guardian` | Infrastructure safety and blast radius |
| `researcher` | Investigation and option analysis |
| `product-manager` | Requirements and user story refinement |
| `engineering-manager` | Delivery metrics and sprint health |
| `ci-workflow-agent` | GitHub Actions and pipeline debugging |

---

## Powers

Pre-built capability packs with deep domain knowledge. These are larger skill bundles for specific technology domains.

| Power | Domain |
|-------|--------|
| `cloud-architect` | Multi-cloud architecture patterns (AWS, GCP, observability) |
| `aws-cost-optimization` | Cost analysis and savings recommendations |
| `aws-lambda-durable-functions` | Durable execution patterns for Lambda |
| `iam-policy-autopilot` | Least-privilege IAM policy generation |
| `pydanticai` | PydanticAI agent framework patterns |
| `servicenow-sdk` | ServiceNow integration patterns |
| `design-system-scaffold` | Design system bootstrapping |
| `ltm-power` | Long-term memory patterns |

---

## Settings

Example MCP server configurations for connecting AI tools to external services.

- `mcp.json` - Example MCP configuration (AWS, memory, web search, etc.)
- `MCP-SETUP.md` - Setup guide for MCP servers

---

## Scripts

Helper automation:

| Script | Purpose |
|--------|---------|
| `self-evolve.sh` | Run self-evolution scan for new patterns |
| `self-update.sh` | Pull latest shared config updates |
| `worktree-agent.sh` | Git worktree management for parallel agent work |

---

## How to Contribute

1. **Add a skill**: Create `skills/<name>/SKILL.md` following the pattern (trigger, process, constraints)
2. **Add a steering rule**: Edit existing steering files or create new ones with frontmatter
3. **Share a pattern**: If you discover an AI workflow that saves time, document it as a skill
4. **Report issues**: If a pattern produces bad results, file an issue so we can fix the guardrails

### Skill Structure

```
skills/
  my-skill/
    SKILL.md          # Main skill definition (trigger, process, constraints)
    .memory.md        # Optional: accumulated lessons from usage
    references/       # Optional: supporting docs loaded on demand
```

### Quality Bar

Every contribution should be:
- **Tool-agnostic** - works with any AI coding tool that reads markdown
- **Templatized** - uses `{{VARIABLES}}` not hardcoded paths or org names
- **Guardrailed** - includes constraints and safety rules, not just happy-path instructions
- **Tested** - the contributor has used the pattern in real work

---

## Design Principles

1. **Guardrails over speed** - every pattern includes what NOT to do
2. **Boring over clever** - obvious solutions that anyone can understand
3. **Compound improvement** - corrections become permanent rules automatically
4. **Tool-agnostic** - markdown patterns work with any AI tool
5. **Progressive disclosure** - skills load references on demand, not upfront
6. **Scope control** - AI touches only what it's asked to, never scope-creeps

---

## FAQ

**Q: Which AI tool does this work with?**
A: Any tool that reads markdown instructions: Kiro CLI, Claude Code, Cursor, Copilot, Gemini CLI, Windsurf, Aider. The patterns are tool-agnostic.

**Q: Do I need all of this?**
A: No. Pick what's relevant. Start with `steering/core-rules.md` and a few skills that match your daily work.

**Q: How do I customise for my team?**
A: Replace the `{{VARIABLES}}` with your team's values. Add team-specific skills. Remove what doesn't apply.

**Q: What's a "steering file" vs a "skill"?**
A: Steering is always active (like team standards). Skills activate only when triggered by specific phrases or task types.

**Q: How do corrections compound?**
A: When the AI makes a mistake and you correct it, the `compounding-engineering` skill captures that correction into a permanent rule. Next session, it won't make the same mistake.
