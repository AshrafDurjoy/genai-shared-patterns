# File Access Rules

## Workspace Access (file tools)

- {{WORKSPACE}}\*\* — full read/write via file tools
- {{CONFIG_DIR}}\*\* — full read/write via file tools

## User Home Access (shell commands)

When the user asks to read or explore files outside the workspace, use shell commands:

- `cat <path>` to read files
- `ls -la <path>` to list directories
- `find <path> -name "pattern"` to search
- `head -n 50 <path>` for previews

Allowed paths (via shell):

- {{HOME}}/Documents/\*\*
- {{HOME}}/Downloads/\*\*
- {{HOME}}/Desktop/\*\*
- {{HOME}}/Projects/\*\*
- {{HOME}}/.aws/\*\* (read-only, never echo secret values)
- {{HOME}}/.ssh/\*\* (read-only, never echo private keys)
- {{HOME}}/.kube/\*\* (read-only)
- {{WORKSPACE}}\*\*

## Forbidden Paths (never access)

- / (root filesystem)
- /System/\*\*
- /Library/\*\*
- /usr/\*\*
- /private/\*\*
- /var/\*\*
- Other users' home directories

## Safety Rules

- Never echo secret values (AWS keys, SSH private keys, tokens)
- Reference secrets by key name, not value
- Ask before writing to paths outside workspace
- Read-only by default for non-workspace paths
