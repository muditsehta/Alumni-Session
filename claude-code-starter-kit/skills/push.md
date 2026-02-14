---
description: Commit and push to GitHub
allowed-tools: Bash(git:*)
---

# Commit and Push

Commit changes and push to current branch.

## Instructions

1. Run `git status` to check state

**If uncommitted changes exist:**
- If user provided description: use it for commit message
- If not: ask "What does this change do?" (one line)
- Stage and commit

**If no changes to commit but unpushed commits exist:**
- Skip to push

**If nothing to commit or push:**
- Say "Nothing to push" and stop

2. Get current branch: `git branch --show-current`
3. Push: `git push origin <branch>` (use `-u` if first push)
4. Show success with branch name

Done. No approval prompts.
