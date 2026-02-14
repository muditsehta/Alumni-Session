# Git Worktree Helper Script
# Provides the 'new-wt' command for easy worktree management

function new-wt {
    <#
    .SYNOPSIS
        Creates a new git worktree in the worktrees folder and opens a terminal there.

    .DESCRIPTION
        This command creates a new git worktree with the specified branch name,
        places it in the ../worktrees/ folder, and automatically opens your IDE.

    .PARAMETER BranchName
        The name of the branch/worktree to create

    .EXAMPLE
        new-wt add-auth
        Creates a new worktree at ../worktrees/add-auth/ with branch 'add-auth'
    #>

    param(
        [Parameter(Mandatory=$true, Position=0)]
        [string]$BranchName
    )

    # Check if we're in a git repository
    $gitCheck = git rev-parse --git-dir 2>$null
    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Not in a git repository!" -ForegroundColor Red
        Write-Host "Make sure you're in the 'main' folder of your project." -ForegroundColor Yellow
        return
    }

    # Check if worktrees folder exists
    $worktreesPath = Join-Path (Get-Location) "..\worktrees"
    if (-not (Test-Path $worktreesPath)) {
        Write-Host "ERROR: 'worktrees' folder not found!" -ForegroundColor Red
        Write-Host "Expected location: $worktreesPath" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "Please create the 'worktrees' folder in your project root:" -ForegroundColor Cyan
        Write-Host "  mkdir ..\worktrees" -ForegroundColor White
        return
    }

    # Construct the worktree path
    $newWorktreePath = Join-Path $worktreesPath $BranchName
    $absolutePath = Resolve-Path $worktreesPath
    $fullWorktreePath = Join-Path $absolutePath $BranchName

    # Check if worktree already exists
    if (Test-Path $newWorktreePath) {
        Write-Host "ERROR: Worktree folder already exists!" -ForegroundColor Red
        Write-Host "Location: $fullWorktreePath" -ForegroundColor Yellow
        Write-Host ""
        Write-Host "If you want to recreate it, first remove the existing worktree:" -ForegroundColor Cyan
        Write-Host "  git worktree remove ..\worktrees\$BranchName" -ForegroundColor White
        return
    }

    # Create the git worktree
    Write-Host "Creating worktree for branch '$BranchName'..." -ForegroundColor Cyan

    $relativePath = "..\worktrees\$BranchName"
    git worktree add -b $BranchName $relativePath

    if ($LASTEXITCODE -ne 0) {
        Write-Host "ERROR: Failed to create worktree!" -ForegroundColor Red
        Write-Host "The branch might already exist. Check with: git branch --list $BranchName" -ForegroundColor Yellow
        return
    }

    Write-Host "Worktree created successfully!" -ForegroundColor Green
    Write-Host "Location: $fullWorktreePath" -ForegroundColor White
    Write-Host ""

    # Copy .env files if they exist
    $envFiles = Get-ChildItem -Path (Get-Location) -Filter ".env*" -File -Force
    if ($envFiles) {
        Write-Host "Copying .env files..." -ForegroundColor Cyan
        foreach ($envFile in $envFiles) {
            Copy-Item -Path $envFile.FullName -Destination $fullWorktreePath -Force
            Write-Host "  Copied $($envFile.Name)" -ForegroundColor Green
        }
    }

    # Copy .claude folder if it exists
    $claudeFolder = Join-Path (Get-Location) ".claude"
    if (Test-Path $claudeFolder) {
        Write-Host "Copying .claude folder..." -ForegroundColor Cyan
        $claudeDest = Join-Path $fullWorktreePath ".claude"
        Copy-Item -Path $claudeFolder -Destination $claudeDest -Recurse -Force
        Write-Host "  Copied .claude folder" -ForegroundColor Green
    }

    Write-Host ""

    # Open IDE at the worktree location
    # CHANGE THIS to your IDE: code, cursor, or zed
    $ide = "code"

    Write-Host "Opening IDE..." -ForegroundColor Cyan
    try {
        & $ide $fullWorktreePath
        Write-Host "IDE opened!" -ForegroundColor Green
        Write-Host ""
        Write-Host "You can now start working on your '$BranchName' branch!" -ForegroundColor White
        Write-Host "Run 'claude' in the new window to start Claude Code." -ForegroundColor DarkGray
    }
    catch {
        Write-Host "Could not open IDE automatically." -ForegroundColor Yellow
        Write-Host "Please open your IDE and navigate to: $fullWorktreePath" -ForegroundColor White
    }
}
