---
description: Create a commit with conventional commit message format
allowed-tools: Bash(git:*)
---

# Commit Changes

Create a commit using conventional commit format.

## Instructions

1. Run `git status` to see changed files
2. Run `git diff --stat` to show summary of changes

**If user provided a description (e.g., `/commit fix login bug`):**
- Use their description to create the commit message
- Format it as conventional commit: `<type>: <their description>`
- Types: feat, fix, docs, style, refactor, perf, test, build, ci, chore

**If no description provided:**
- Ask: "What does this change do?" (one line)
- Use their answer to create the message

3. Stage all changes: `git add .`
4. Commit with the message
5. Show: `git log -1 --oneline`

Done. No approval prompts needed - just commit.
