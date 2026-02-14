# Notification script for Claude Code hooks
param([string]$Type = "complete")

# Read hook input
$hookInput = $null
try {
    $inputText = [Console]::In.ReadToEnd()
    if ($inputText) { $hookInput = $inputText | ConvertFrom-Json }
} catch {}

# Get current path
$currentPath = if ($hookInput -and $hookInput.cwd) { $hookInput.cwd } else { (Get-Location).Path }
$pathParts = $currentPath -split '[\\/]'

# Find project name and branch
$projectName = "Unknown"
$branchName = "Main"

$worktreesIndex = [array]::IndexOf($pathParts, "worktrees")
if ($worktreesIndex -lt 0) { $worktreesIndex = [array]::IndexOf($pathParts, "Worktrees") }

if ($worktreesIndex -gt 0) {
    $projectName = $pathParts[$worktreesIndex - 1]
    if ($worktreesIndex + 1 -lt $pathParts.Length) {
        $branchName = $pathParts[$worktreesIndex + 1]
    }
} else {
    $currentFolder = $pathParts[-1]
    if ($currentFolder -eq "main" -or $currentFolder -eq "Main") {
        $projectName = $pathParts[-2]
        $branchName = "Main"
    } else {
        $projectName = $currentFolder
        try {
            Push-Location $currentPath -ErrorAction SilentlyContinue
            $gitBranch = git rev-parse --abbrev-ref HEAD 2>$null
            if ($gitBranch) { $branchName = $gitBranch }
            Pop-Location
        } catch {}
    }
}

# Set title based on type
if ($Type -eq "attention") {
    $title = "ATTENTION"
} else {
    $title = "COMPLETED"
}

# Icon path - uses the icon from the same folder as this script
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$iconPath = Join-Path $scriptDir "claude-code-icon.ico"

# Show toast notification
[Windows.UI.Notifications.ToastNotificationManager, Windows.UI.Notifications, ContentType = WindowsRuntime] | Out-Null
[Windows.Data.Xml.Dom.XmlDocument, Windows.Data.Xml.Dom.XmlDocument, ContentType = WindowsRuntime] | Out-Null

$toastXml = @"
<toast>
    <visual>
        <binding template="ToastGeneric">
            <image placement="appLogoOverride" src="$iconPath"/>
            <text>$title</text>
            <text>Project: $projectName</text>
            <text hint-style="captionSubtle">Branch: $branchName</text>
        </binding>
    </visual>
    <audio silent="true"/>
</toast>
"@

$xml = New-Object Windows.Data.Xml.Dom.XmlDocument
$xml.LoadXml($toastXml)
$toast = New-Object Windows.UI.Notifications.ToastNotification $xml
[Windows.UI.Notifications.ToastNotificationManager]::CreateToastNotifier("Microsoft.WindowsTerminal_8wekyb3d8bbwe!App").Show($toast)

# Play sound
(New-Object Media.SoundPlayer 'C:\Windows\Media\Windows Message Nudge.wav').PlaySync()
