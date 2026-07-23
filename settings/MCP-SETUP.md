# MCP Server Setup

MCP (Model Context Protocol) servers are plugins that give AI coding tools access to external services: AWS, Terraform, web search, memory, and more. Without them, your tool can only read/write files and run commands. With them, it can query APIs, validate infrastructure, search the web, and remember things across sessions.

## Compatibility

MCP is supported by:
- Kiro CLI
- Claude Code
- Cursor
- Windsurf
- VS Code (GitHub Copilot)
- Any tool implementing the MCP protocol

## Setup

### Step 1: Copy the template

```bash
# Replace with your tool's config directory
cp settings/mcp.json ~/.your-tool/settings/mcp.json
```

Common locations:
| Tool | Config path |
|------|-------------|
| Kiro CLI | `~/.kiro/settings/mcp.json` |
| Claude Code | `~/.claude/settings/mcp.json` |
| Cursor | `~/.cursor/mcp.json` |

### Step 2: Replace placeholders

Open the copied `mcp.json` and replace:

| Placeholder | What to put | Where to get it |
|-------------|-------------|-----------------|
| `<YOUR_BRAVE_API_KEY>` | Your Brave Search API key | https://brave.com/search/api/ (free tier available) |
| `<YOUR_AWS_PROFILE>` | Your AWS SSO profile name | Check `~/.aws/config` for your profile name |

### Step 3: Install prerequisites

```bash
# Node.js MCP servers (installed automatically via npx)
# Nothing to do for these - npx handles it

# Python MCP servers (if using uvx-based servers)
pip install uv  # or: brew install uv
```

## What Each Server Does

| Server | Purpose | Required? |
|--------|---------|-----------|
| `memory-enhanced` | Knowledge graph for persistent memory | Recommended |
| `brave-search` | Web search for current information | Recommended |
| `context7` | Library documentation lookup | Optional |
| `aws` | AWS CLI via MCP (sandboxed) | If using AWS |
| `atlassian` | Jira + Confluence integration | If using Atlassian |

## Troubleshooting

**Server won't start:**
- Check the command exists: `which npx`, `which uvx`
- Check API keys are set (not still placeholders)
- Run the command manually to see error output

**Timeout errors:**
- MCP servers have a startup timeout. If a server is slow, increase the timeout in your tool's settings.

**Permission errors:**
- Ensure your AWS profile has valid credentials: `aws sts get-caller-identity --profile <YOUR_PROFILE>`
