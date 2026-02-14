# Claude Code Starter Kit

This folder contains a complete set of Claude Code customizations. When the user asks you to "set things up", "install these", or "configure my Claude Code", follow the instructions below.

## What's In This Folder

### Status Line (live info bar at the bottom of Claude Code)
- `scripts/statusline.ps1` - Windows version (PowerShell)
- `scripts/statusline.sh` - macOS/Linux version (Bash, requires `jq`)

### Slash Command Skills (type `/command` in Claude Code)
- `skills/commit.md` - `/commit` — create a conventional commit
- `skills/push.md` - `/push` — commit and push to GitHub
- `skills/pr.md` - `/pr` — create a pull request with auto-generated description
- `skills/sync.md` - `/sync` — update main and rebase current branch
- `skills/humanize.md` - `/humanize` — rewrite AI-generated text to sound human

### Terminal Helper (Windows only — run directly in PowerShell)
- `scripts/worktree-helpers.ps1` - `new-wt` command for creating git worktrees

### Desktop Notifications (Windows only)
- `hooks/notify.ps1` - Toast notification script
- `hooks/claude-code-icon.ico` - Notification icon

### n8n + Supabase Guide (separate — not auto-installed)
- `n8n-supabase-setup.md` - Manual guide for connecting n8n and Supabase to Claude Code

---

## STEP 1: Gather All Information First

**IMPORTANT: Do NOT start installing anything until you have all answers and the user has confirmed.**

Ask the user these questions upfront:

1. **What OS are you on?** (Windows / macOS / Linux)
2. **What IDE/code editor do you use?** (VS Code / Cursor / Zed / Other)

Then detect automatically:
3. **Home directory path** — run the appropriate command to get it (e.g., `echo $HOME` or `echo %USERPROFILE%`)

---

## STEP 2: Show the Plan and Confirm

Based on their answers, show the user exactly what will be installed and where. Tailor the plan to their OS.

**For Windows users, show:**
```
Here's what I'll set up for you:

1. Status line script     → ~/.claude/statusline.ps1
   (adds live model, context usage, branch, project info)

2. 5 slash commands       → ~/.claude/commands/
   /commit, /push, /pr, /sync, /humanize

3. new-wt terminal command → PowerShell profile
   (creates git worktrees with: new-wt branch-name)
   IDE will be set to: [their IDE choice]

4. Desktop notifications  → ~/.claude/hooks/
   (toast alerts when Claude finishes or needs attention)

Settings file will be updated: ~/.claude/settings.json
PowerShell profile will be updated: [detected profile path]

No existing settings will be overwritten — everything is merged.

Shall I proceed?
```

**For macOS/Linux users, show:**
```
Here's what I'll set up for you:

1. Status line script     → ~/.claude/statusline.sh
   (adds live model, context usage, branch, project info)
   Note: requires jq — I'll check if it's installed

2. 5 slash commands       → ~/.claude/commands/
   /commit, /push, /pr, /sync, /humanize

Settings file will be updated: ~/.claude/settings.json

Skipping (Windows only): new-wt command, desktop notifications

No existing settings will be overwritten — everything is merged.

Shall I proceed?
```

**Wait for the user to confirm before doing anything.**

---

## STEP 3: Install Status Line

**Copy the script:**
- Windows: Copy `scripts/statusline.ps1` to `~/.claude/statusline.ps1`
- macOS/Linux: Copy `scripts/statusline.sh` to `~/.claude/statusline.sh` and make it executable (`chmod +x`)

**macOS/Linux only:** Check if `jq` is installed (`which jq`). If not, tell the user:
- macOS: `brew install jq`
- Linux: `sudo apt install jq`

**Update settings:**
- Read the user's `~/.claude/settings.json` (create if it doesn't exist)
- MERGE the `statusLine` entry (don't overwrite existing settings):

Windows:
```json
"statusLine": {
  "type": "command",
  "command": "powershell -NoProfile -ExecutionPolicy Bypass -File <HOME_DIR>\\.claude\\statusline.ps1"
}
```

macOS/Linux:
```json
"statusLine": {
  "type": "command",
  "command": "bash ~/.claude/statusline.sh"
}
```

---

## STEP 4: Install Slash Command Skills

- Create `~/.claude/commands/` directory if it doesn't exist
- Copy ALL skill files from `skills/` to `~/.claude/commands/`:
  - `commit.md`
  - `push.md`
  - `pr.md`
  - `sync.md`
  - `humanize.md`

---

## STEP 5: Install `new-wt` Terminal Command (Windows only)

**Skip for macOS/Linux** — tell them this is Windows-only for now.

**Copy the script:**
- Create `~/.claude/scripts/` directory if it doesn't exist
- Copy `scripts/worktree-helpers.ps1` to `~/.claude/scripts/worktree-helpers.ps1`
- **Update the `$ide` variable** in the copied file based on user's IDE:
  - VS Code → `$ide = "code"`
  - Cursor → `$ide = "cursor"`
  - Zed → `$ide = "zed"`

**Add to PowerShell profile:**
- Get profile path: run `$PROFILE` in PowerShell
- If the profile file doesn't exist, create it
- APPEND this block (never overwrite the profile):

```powershell
# Load Git Worktree Helpers
if (Test-Path "$HOME\.claude\scripts\worktree-helpers.ps1") {
    . "$HOME\.claude\scripts\worktree-helpers.ps1"
}
```

---

## STEP 6: Install Desktop Notifications (Windows only)

**Skip for macOS/Linux** — tell them this is Windows-only for now.

**Copy files:**
- Create `~/.claude/hooks/` directory if it doesn't exist
- Copy `hooks/notify.ps1` to `~/.claude/hooks/notify.ps1`
- Copy `hooks/claude-code-icon.ico` to `~/.claude/hooks/claude-code-icon.ico`

**MERGE the `hooks` entry into `~/.claude/settings.json`:**

```json
"hooks": {
  "Stop": [
    {
      "hooks": [
        {
          "type": "command",
          "command": "powershell -NoProfile -ExecutionPolicy Bypass -File <HOME_DIR>\\.claude\\hooks\\notify.ps1 -Type complete"
        }
      ]
    }
  ],
  "Notification": [
    {
      "hooks": [
        {
          "type": "command",
          "command": "powershell -NoProfile -ExecutionPolicy Bypass -File <HOME_DIR>\\.claude\\hooks\\notify.ps1 -Type attention"
        }
      ]
    }
  ]
}
```

---

## STEP 7: Final Summary

Show the user what was installed:

```
All done! Here's what was set up:

[Only show items relevant to their OS]

- Status line           → ~/.claude/statusline.[ps1/sh]
- /commit               → ~/.claude/commands/commit.md
- /push                 → ~/.claude/commands/push.md
- /pr                   → ~/.claude/commands/pr.md
- /sync                 → ~/.claude/commands/sync.md
- /humanize             → ~/.claude/commands/humanize.md
- new-wt command        → PowerShell profile (Windows)
- Desktop notifications → ~/.claude/hooks/ (Windows)

To activate everything:
1. Restart Claude Code (for status line + slash commands)
2. Restart PowerShell (for new-wt command) [Windows only]

Bonus: Check out n8n-supabase-setup.md in this folder
for connecting Claude Code to n8n and Supabase.
```

---

## Important Rules
- NEVER start installing without user confirmation
- NEVER overwrite existing settings — always MERGE
- NEVER overwrite the PowerShell profile — always APPEND
- Create directories if they don't exist
- Replace `<HOME_DIR>` with the actual detected home directory path everywhere
