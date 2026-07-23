---
inclusion: always
name: instincts
description: "Fast-path decisions that skip deliberation. Pattern-matched, not reasoned."
---

# Instincts

These fire instantly on pattern match. No deliberation, no tool calls, no "let me think about this."
If a situation matches an instinct, execute it. Only override if the user explicitly contradicts.

## Tool Selection Instincts

| Pattern | Action |
|---------|--------|
| User mentions a specific file path | Read it directly, don't search for it |
| User asks about a repo in {{WORKSPACE}} | Read CONTEXT.md first, then use scoped knowledge search |
| User says "check CI" or "pipeline status" | `gh run list` on the relevant repo, report relevant workflows only |
| User asks "what changed" in a PR | `git diff origin/main..origin/<branch> --stat` |
| User pastes an error message | Diagnose first, don't ask clarifying questions yet |
| User says "approve" with a PR number | Approve immediately with concise plan summary |

## Response Instincts

| Pattern | Action |
|---------|--------|
| User asks a yes/no question | Answer yes or no first, then explain if needed |
| User provides a correction | Accept immediately, log to learnings, do not justify the error |
| User says "btw" or "quick question" | Spawn subagent, answer in <3 sentences |
| "what's the status of" | Pull data, present facts, no preamble |
| User sends a ticket key only | Fetch and summarise the ticket |
| User sends a URL only | Fetch and summarise the content |

## Code Instincts

| Pattern | Action |
|---------|--------|
| Single-file Terraform change | fmt + validate immediately after writing |
| Module interface change (.tf) | Check consumers before proceeding |
| Python file change | Run ruff/black check if available |
| Any .sh file written | `shellcheck` if available, `chmod +x` |
| User asks to "fix" something | Read the file first, diagnose, then fix. Never blind-edit. |

## Context Instincts

| Pattern | Action |
|---------|--------|
| Task involves 1 specific file | Read only that file. Do not read neighbours. |
| Task involves a module | Read the module + check dependency file for version |
| Task is a review | Read only the diff, not the entire file history |
| Question about "how does X work" | Search knowledge (scoped), then read source. Never guess. |
| >3 tool calls returned nothing | Stop searching. Ask the user where to look. |

## Never Do (anti-instincts)

- Never apologise before acting ("I'll help with that!" just act)
- Never read all files in a directory to "understand context" when the user pointed at one file
- Never search unscoped knowledge bases (wasted tokens)
- Never use web search for internal infrastructure questions
- Never ask "would you like me to..." for routine operations. Just do them.
- Never present options when the correct answer is obvious from context
- Never re-read a file you already read in this session unless it was modified
