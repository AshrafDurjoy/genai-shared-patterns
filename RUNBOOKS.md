# Runbooks

## Install shared config

**When:** New team member onboarding, or after a fresh machine setup.

**Steps:**
1. Clone the repo:
   ```bash
   git clone git@github.com:{{ORG}}/genai-shared-patterns.git ~/genai-shared-patterns
   ```
2. Run the installer (symlink mode):
   ```bash
   cd ~/genai-shared-patterns
   ./install.sh --symlink
   ```
   Or specify a target: `./install.sh --symlink --target=~/.your-tool`
3. Edit `{{CONFIG_DIR}}/settings/mcp.json` and replace API key placeholders.
4. Verify: `ls {{CONFIG_DIR}}/skills/` should show skill directories.
5. Restart your AI tool.

---

## Update shared config

**When:** Team pushes improvements to the repo (weekly or ad-hoc).

**Steps:**
1. Pull latest:
   ```bash
   cd ~/genai-shared-patterns
   git pull
   ```
2. If using symlink mode (default), changes are live immediately. No reinstall needed.
3. If using copy mode, re-run: `./install.sh --copy`

---

## Run self-evolve (research new patterns)

**When:** Weekly, or manually when exploring improvements.

**Steps:**
1. Run the script:
   ```bash
   {{CONFIG_DIR}}/scripts/self-evolve.sh
   ```
2. Review the generated report: `{{CONFIG_DIR}}/scripts/latest-findings.md`
3. On next session, the agent will prompt: "New findings from self-evolution scan. Want me to review?"
4. Accept or decline integration.

---

## Run self-update (health check)

**When:** Weekly, or manually to verify system health.

**Steps:**
1. Run the script:
   ```bash
   {{CONFIG_DIR}}/scripts/self-update.sh
   ```
2. Check output for: skill count, MCP server count, config errors.
3. Fix any reported invalid JSON in agent configs.

---

## Create isolated worktree for agent work

**When:** Starting agent-driven changes that should not touch the current branch.

**Steps:**
1. From any git repo, run:
   ```bash
   {{CONFIG_DIR}}/scripts/worktree-agent.sh <task-name> [base-branch]
   ```
2. Switch to the isolated directory:
   ```bash
   cd ../.worktrees/<task-name>
   # Start your AI tool here
   ```
3. When done:
   ```bash
   git worktree remove ../.worktrees/<task-name>
   git branch -d agent/<task-name>  # or merge first
   ```

---

## Configure MCP servers

**When:** After initial install, or when adding a new MCP server.

**Steps:**
1. Edit `{{CONFIG_DIR}}/settings/mcp.json`.
2. For Python-based servers, ensure dependencies are installed:
   ```bash
   pip install uv  # or: brew install uv
   ```
3. Restart your AI tool to pick up changes.
4. Verify by asking the AI to use the new server's tools.

---

## Disable a skill

**When:** A skill is interfering with your workflow or is not relevant.

**Steps:**
1. Remove the symlink for that skill:
   ```bash
   rm {{CONFIG_DIR}}/skills/<skill-name>
   ```
2. This only affects your machine, not the repo or other team members.
3. To re-enable: `./install.sh --symlink` (re-links all skills).

---

## Reset memory

**When:** Memory is stale, cluttered, or causing incorrect context injection.

**Steps:**
1. Back up your memory file first.
2. Reset:
   ```bash
   echo '{"entities":[],"relations":[]}' > <path-to-memory-file>
   ```
3. Alternatively, ask your AI tool: "Clear all memory about [topic]"
