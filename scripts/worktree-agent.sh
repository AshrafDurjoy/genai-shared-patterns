#!/bin/bash
# Git Worktree Agent Isolation
# Creates an isolated worktree for agent work, merges back when done
# Works with any AI coding tool that supports terminal access
#
# Usage: worktree-agent.sh <task-name> [base-branch]

set -uo pipefail

TASK_NAME="${1:-agent-task}"
BASE_BRANCH="${2:-$(git branch --show-current)}"
WORKTREE_DIR="../.worktrees/${TASK_NAME}"
BRANCH_NAME="agent/${TASK_NAME}"

echo "Creating isolated worktree for: $TASK_NAME"
echo "   Base: $BASE_BRANCH"
echo "   Branch: $BRANCH_NAME"
echo "   Path: $WORKTREE_DIR"

# Create worktree
git worktree add -b "$BRANCH_NAME" "$WORKTREE_DIR" "$BASE_BRANCH" 2>/dev/null || {
    echo "Worktree or branch already exists. Reusing."
    git worktree add "$WORKTREE_DIR" "$BRANCH_NAME" 2>/dev/null || true
}

echo "Worktree ready at: $(cd "$WORKTREE_DIR" && pwd)"
echo ""
echo "To work in isolation:"
echo "  cd $WORKTREE_DIR"
echo "  # Start your AI tool here - isolated from main checkout"
echo ""
echo "When done:"
echo "  git worktree remove $WORKTREE_DIR"
echo "  git branch -d $BRANCH_NAME  # or merge first"
