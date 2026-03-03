#!/usr/bin/env zsh
# Claude Code worktree manager
# Usage: c <branchname> [initial prompt]
#
# Creates a git worktree for the given branch alongside the current repo,
# cd's into it, and launches claude with an optional initial prompt.
#
# Examples:
#   c feature-auth
#   c fix-bug "fix the login timeout issue"
function c() {
  if [[ $# -lt 1 ]]; then
    echo "Usage: c <branchname> [initial prompt]"
    return 1
  fi

  local branch="mw/$1"
  shift
  local prompt="$*"
  local repo=$(basename "$(pwd)")
  local worktree_path="../${repo}-${branch}"

  # Try creating a new branch, fall back to existing branch
  if ! git worktree add "$worktree_path" -b "$branch" 2>/dev/null; then
    git worktree add "$worktree_path" "$branch" || return 1
  fi

  cd "$worktree_path"

  if [[ -n "$prompt" ]]; then
    claude "$prompt"
  else
    claude
  fi

  # Auto-cleanup: return to original repo and remove worktree
  cd - > /dev/null
  echo "Cleaning up worktree ${worktree_path}..."
  git worktree remove "$worktree_path" --force 2>/dev/null
  git worktree prune
  echo "Worktree removed."
}
