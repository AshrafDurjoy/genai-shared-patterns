---
name: hermes-multiagent
description: 17 specialized agent roles for multi-agent orchestration covering research, planning, implementation, quality, and infrastructure. Use when orchestrating complex multi-step work across multiple domains, or when you need to think about a problem from multiple specialist perspectives.
---

# Hermes Multi-Agent System

17 specialized agent roles that can be spawned as subagents for complex tasks.

## Agent Roles

### Research Agents
- **Researcher** — Deep exploration of codebases, docs, and external sources
- **Analyst** — Data analysis, pattern recognition, trend identification
- **Finder** — Locate specific code, files, patterns, or information

### Planning Agents
- **Architect** — System design, module boundaries, interface design
- **Planner** — Break work into steps, sequence tasks, identify dependencies

### Implementation Agents
- **Coder** — Write new code following project patterns
- **Editor** — Modify existing code with minimal disruption
- **Refactorer** — Improve code structure without changing behavior
- **Fixer** — Fix bugs with minimal, targeted changes

### Quality Agents
- **Reviewer** — Code review for correctness, style, and maintainability
- **Tester** — Write and run tests, identify coverage gaps
- **Debugger** — Systematic diagnosis of failures
- **Security** — Vulnerability assessment, threat modeling

### Documentation Agents
- **Documenter** — Write and update documentation
- **Commenter** — Add inline code comments and explanations

### Infrastructure Agents
- **DevOps** — CI/CD, deployment, infrastructure automation
- **Monitor** — Observability, alerting, performance tracking

## Orchestration Pattern

For complex tasks, spawn multiple roles in sequence or parallel:

```
Research phase:  [researcher] + [finder] in parallel
Planning phase:  [architect] → [planner] (sequential)
Implementation:  [coder] or [editor] or [refactorer]
Quality gate:    [reviewer] + [security] + [tester] in parallel
Documentation:   [documenter] + [commenter]
```

## Usage

When a task is complex enough to benefit from multiple perspectives:
1. Identify which roles are needed
2. Spawn them as subagents with role-specific instructions
3. Synthesize their outputs into a unified plan/result
