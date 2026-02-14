# Read JSON input from stdin
$input = $input | Out-String | ConvertFrom-Json

# Escape character
$esc = [char]27

# ANSI color codes
$reset = "$esc[0m"
$bold = "$esc[1m"
$dim = "$esc[2m"

$cyan = "$esc[36m"
$magenta = "$esc[35m"
$yellow = "$esc[33m"
$green = "$esc[32m"
$red = "$esc[31m"
$white = "$esc[97m"

# Model
$modelValue = $input.model.display_name
$model = "${dim}Model:${reset} $cyan$modelValue$reset"

# Context Usage
$usedPercentage = $input.context_window.used_percentage

if ($null -ne $usedPercentage) {
    $pct = [Math]::Round($usedPercentage, 1)
    if ($pct -lt 50) {
        $pctColor = $green
    } elseif ($pct -lt 75) {
        $pctColor = $yellow
    } else {
        $pctColor = $red
    }
    $contextUsage = "${dim}Context Usage:${reset} $pctColor$pct%$reset"
} else {
    $contextUsage = "${dim}Context Usage:${reset} ${green}0%$reset"
}

# Branch/Worktree detection
$branchValue = "No repo"
$cwd = $input.workspace.current_dir

# Normalize path
if ($cwd) { $cwd = $cwd -replace '/', '\' }
if (-not $cwd -or $cwd -eq "") { $cwd = (Get-Location).Path }

$gitPath = Join-Path $cwd ".git"
$branchLabel = "Branch:"
$unpushedIndicator = ""

if (Test-Path $gitPath) {
    try {
        $branch = git -C $cwd --no-optional-locks symbolic-ref --short HEAD 2>$null
        if ($branch) {
            $branchValue = $branch
        } else {
            $head = git -C $cwd --no-optional-locks rev-parse --short HEAD 2>$null
            if ($head) { $branchValue = "HEAD:$head" }
        }
    } catch {
        $branchValue = "No repo"
    }

    # Show "Worktree:" if branch isn't on remote, "Branch:" if it is
    if ($branchValue -ne "No repo" -and -not $branchValue.StartsWith("HEAD:")) {
        try {
            $remoteBranch = git -C $cwd --no-optional-locks branch -r 2>$null |
                            Where-Object { $_ -match "origin/$branchValue(\s|$)" }
            if (-not $remoteBranch) {
                $branchLabel = "Worktree:"
            } else {
                $branchLabel = "Branch:"
                $unpushedCount = git -C $cwd --no-optional-locks rev-list --count "origin/$branchValue..HEAD" 2>$null
                if ($unpushedCount -and [int]$unpushedCount -gt 0) {
                    $unpushedIndicator = " ${cyan}`u{2191}$unpushedCount${reset}"
                }
            }
        } catch {
            $branchLabel = "Worktree:"
        }
    }
}
$branchDisplay = "${dim}$branchLabel${reset} $yellow$branchValue$reset$unpushedIndicator"

# Project name (uses the current directory name)
$projectValue = Split-Path $cwd -Leaf
$project = "${dim}Project:${reset} $magenta$projectValue$reset"

# Build output
$sep = " | "
$output = $model + $sep + $contextUsage + $sep + $branchDisplay + $sep + $project
Write-Output $output
