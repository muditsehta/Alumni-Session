---
description: Update main branch and rebase current branch on latest main
allowed-tools: Bash(git:*)
---

# Sync Branch with Main

Update the main branch with latest changes from GitHub and rebase the current branch on top of the updated main.

## Instructions

### Step 1: Check Current Branch

Run `git branch --show-current` to get the current branch name.

**If on `main` branch:**
- Run: `git pull origin main`
- Show: "Main branch updated successfully"
- Exit (no rebase needed)

**If on a feature branch:**
- Store branch name for later
- Continue to Step 2

### Step 2: Check for Uncommitted Changes

Run `git status --short` to check for uncommitted changes.

**If uncommitted changes exist:**
- Inform user: "You have uncommitted changes. Stashing them temporarily..."
- Run: `git stash push -m "Auto-stash before sync"`
- Remember we stashed (for Step 6)

**If working directory is clean:**
- Continue to Step 3

### Step 3: Update Main Branch

**Option A: If in a worktree structure**
- Navigate to main: `cd ../main`
- Pull latest: `git pull origin main`
- Navigate back to original directory

**Option B: If in the main repository (not worktree)**
- Checkout main: `git checkout main`
- Pull latest: `git pull origin main`
- Checkout back: `git checkout <original-branch>`

### Step 4: Rebase Current Branch on Main

Run: `git rebase main`

**If rebase succeeds:**
- Continue to Step 5

**If rebase has conflicts:**
- Show conflicting files
- Guide user to resolve, then `git rebase --continue`
- Or offer `git rebase --abort` to cancel

### Step 5: Restore Stashed Changes

**If we stashed in Step 2:**
- Run: `git stash pop`

### Step 6: Final Status

Show summary:
```
Sync Complete

Branch: <branch-name>
Base: main (up to date)
Status: <clean / X files changed>
```

**If local has diverged from remote after rebase:**
- Warn: force push needed
- Suggest: `git push --force-with-lease origin <branch-name>`
- Ask for confirmation before force pushing

Done.
