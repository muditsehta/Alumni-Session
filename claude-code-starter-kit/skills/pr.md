---
description: Create a pull request
allowed-tools: Bash(git:*), Bash(gh:*)
---

# Create Pull Request

Create a GitHub PR for the current branch.

## Instructions

1. Check not on main: `git branch --show-current`
   - If on main: "Create a feature branch first" and stop

2. Push if needed: `git push -u origin <branch>`

3. Get changes: `git log main..<branch> --oneline`

4. **If user provided description (e.g., `/pr adds user authentication`):**
   - Use it for PR title and summary

   **If not:**
   - Ask: "What does this PR do?" (one line)

5. Create PR:
```bash
gh pr create --title "<title>" --body "## Summary
<user's description expanded to 1-2 sentences>

## Changes
<bullet list from commits>

## Test Plan
- [ ] Tested locally

---
Generated with [Claude Code](https://claude.ai/code)"
```

6. Show PR URL

Done. No approval prompts.
