# Architecture Decisions

## 1. Symlink-first installation with copy exception for secrets
**What:** `install.sh` defaults to `--symlink` mode, creating symbolic links from the config directory to the repo. `settings/mcp.json` is explicitly copied (not symlinked) and skipped if already present.
**Why:** `git pull` delivers skill/steering updates instantly to all users, while user secrets (API keys, profiles) in `mcp.json` are never overwritten or committed back to the repo. Decouples shared config velocity from per-user secrets.

## 2. Skills are auto-triggered via pattern detection, not explicit commands
**What:** Agent configurations use regex patterns to detect user intent and inject the appropriate skill context. Users never invoke skills by name.
**Why:** Reduces cognitive load. Users talk naturally and the AI activates the right skill. Eliminates the need to memorise skill names or commands.

## 3. Proactive review on session exit
**What:** Agent configurations can block session exit when files have been modified, requiring review subagents to run before finishing.
**Why:** Enforces "review by default" without user opt-in. Trades session speed for guaranteed coverage on every code change. Important for infrastructure code in regulated environments.

## 4. Parallel fan-out with no inter-subagent communication
**What:** Multi-agent orchestration spawns up to 4 subagents simultaneously, but subagents cannot communicate with each other, only through the main agent relay.
**Why:** Simplifies the concurrency model (no shared state, no race conditions, no deadlocks). The main agent synthesises findings. Accepts relay overhead for architectural simplicity.

## 5. Self-evolve is research-only, never auto-applies changes
**What:** Self-evolution scripts scrape changelogs and repos for improvements but only generate reports. They never modify skills, agents, or steering directly.
**Why:** Human-in-the-loop for all behavioural changes. An AI modifying its own instructions without review is an unacceptable risk, especially in regulated environments.

## 6. Single shared memory across surfaces
**What:** All AI tool surfaces (IDE extension, CLI) read/write the same knowledge graph.
**Why:** Ensures decisions made in one surface are immediately available in the other without sync mechanisms. A single source of truth is simpler than bidirectional sync.

## 7. Orchestrator has unrestricted access, subagents are restricted
**What:** The primary agent has full tool access. Security is enforced at the subagent level (each gets limited tools) and via review gates.
**Why:** The orchestrator needs maximum capability to coordinate effectively. Restricting tools happens at the delegation boundary, not the orchestrator itself.

## 8. Powers are self-contained domain packs, distinct from skills
**What:** Powers contain their own steering rules, MCP configs, examples, and documentation. Skills are single SKILL.md files. Two-tier system for different complexity levels.
**Why:** Simple tasks (commit message, code review) need lightweight single-file skills. Complex domains (cost optimization, architecture) need full context packs. Avoids bloating the skill format for heavy domains.

## 9. Coding guidelines bias toward caution over speed
**What:** Steering explicitly biases toward caution: no features beyond what was asked, no adjacent improvements, no abstractions for single-use code.
**Why:** Addresses the known LLM tendency to over-engineer. In infrastructure code, unnecessary changes increase blast radius. Constraining output to exactly what was requested reduces risk.

## 10. Tool-agnostic patterns with tool-specific extensions
**What:** Core patterns (skills, steering) are pure markdown readable by any AI tool. Tool-specific features (agents/ with hooks, powers/ with Kiro format) live in clearly labelled directories.
**Why:** Maximises adoption across teams using different tools while still allowing teams to contribute tool-specific enhancements. Generic patterns are the foundation, tool-specific configs are optional layers on top.
