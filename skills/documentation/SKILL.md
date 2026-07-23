---
name: documentation
description: Generate or improve documentation for code, APIs, architecture, or processes. Use when the user asks to document something, create a README, write ADRs, or explain code.
---

# Documentation Generator

Create clear, maintainable documentation.

## Document Types

### README.md

```markdown
# Project Name

Brief description (1-2 sentences)

## Quick Start

- Prerequisites
- Installation
- Basic usage

## Architecture

- High-level diagram or description
- Key components

## Development

- Setup instructions
- Running tests
- Contributing guidelines

## Deployment

- Environments
- CI/CD pipeline
- Configuration
```

### Architecture Decision Record (ADR)

```markdown
# ADR-NNN: Title

## Status

Proposed | Accepted | Deprecated | Superseded by ADR-XXX

## Context

What is the issue that we're seeing that is motivating this decision?

## Decision

What is the change that we're proposing and/or doing?

## Consequences

What becomes easier or more difficult because of this change?
```

### Runbook

```markdown
# Runbook: <Service/Process>

## Overview

What this covers and when to use it

## Prerequisites

- Access requirements
- Tools needed

## Procedures

### Normal Operation

Step-by-step for routine tasks

### Troubleshooting

Common issues and resolutions

### Escalation

When and how to escalate
```

## Style Rules

- Write for the reader who will maintain this in 6 months
- Lead with the most important information
- Use concrete examples over abstract descriptions
- Keep sentences short and direct
- Use code blocks for commands and configuration
- Link to related docs rather than duplicating
