# Tool Compatibility

These patterns work with any AI tool that reads markdown instructions. Here is how each tool ingests them.

## Full Compatibility

| Tool | Config Location | Skills | Steering | Agents | Power Packs |
|------|----------------|--------|----------|--------|-------------|
| Claude Code | `.claude/` or project `CLAUDE.md` | Full | Full | Via prompts | Full |
| Kiro CLI | `~/.kiro/` | Full | Full | Full (JSON) | Full |
| Cursor | `.cursor/rules/` | Full | As rules | Via prompts | Full |
| Windsurf | `.windsurfrules` or project root | Full | As rules | Via prompts | Partial |
| Copilot | `.github/copilot-instructions.md` | Partial | Full | N/A | Partial |
| Gemini CLI | Project `GEMINI.md` or context | Full | Full | Via prompts | Full |
| Aider | `.aider.conf.yml` conventions | Partial | Full | N/A | Partial |
| Codex CLI | `AGENTS.md` in project root | Full | Full | Via prompts | Full |

## How to Install

### Claude Code
```bash
# Project-level (recommended)
cp steering/core-rules.md CLAUDE.md
cp -r skills/ .claude/skills/

# Or user-level
cp steering/core-rules.md ~/.claude/CLAUDE.md
```

### Cursor
```bash
mkdir -p .cursor/rules
cp steering/*.md .cursor/rules/
cp -r skills/ .cursor/skills/
```

### Kiro CLI
```bash
./install.sh --target=~/.kiro
```

### Codex CLI
```bash
cat steering/core-rules.md > AGENTS.md
```

### Any Other Tool
Copy the markdown files wherever your tool reads instructions from. These are plain markdown. No proprietary format.

## What Works Where

| Feature | Needs | Available In |
|---------|-------|-------------|
| Skills (SKILL.md) | Tool reads markdown files from a directory | All tools |
| Steering (always-on rules) | Tool supports system-level instructions | All tools |
| Agent personas (JSON) | Tool supports named agent configs | Kiro, Claude Code |
| Power packs (bundled domains) | Tool reads nested markdown | All tools |
| Hooks (auto-triggers) | Tool supports event-driven hooks | Kiro |
| MCP integration | Tool supports MCP protocol | Claude Code, Kiro, Cursor, Windsurf |
