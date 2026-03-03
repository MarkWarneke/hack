# hack

Personal shell customizations and workflow scripts.

## Setup

Add this to your `~/.zshrc`:

```sh
for f in ~/src/github.com/MarkWarneke/hack/zshrc/*.sh; do
  source "$f"
done
```

All `.sh` files in `zshrc/` are automatically sourced on shell startup. To add a new function, just drop a file in the directory — no need to edit `.zshrc`.

Reload after changes:

```sh
source ~/.zshrc
```

## zshrc/

| Script | Description |
|---|---|
| `claude-worktree.sh` | `c <branch> [prompt]` — creates a git worktree and launches Claude Code |

### claude-worktree

```sh
# Create worktree on new branch + open Claude
c feature-auth

# With an initial prompt
c fix-bug "fix the login timeout issue"
```

Creates a worktree at `../<repo>-<branch>`, cd's into it, and starts `claude`. Tries to create a new branch first, falls back to an existing one. When Claude exits, the worktree is automatically removed and you're returned to the original directory.
