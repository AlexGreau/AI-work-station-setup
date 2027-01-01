# Workstation setup for Claude Code / Zed on Windows.
#
# Usage (from the repo folder, in PowerShell):
#   .\install.ps1                              # install skills for all projects (~\.claude\skills)
#   .\install.ps1 -Project C:\code\myrepo      # install skills into one project only
#   .\install.ps1 -InitProject C:\code\myrepo  # scaffold the three project-level skills into a repo
#   .\install.ps1 -SkipZed                     # don't touch Zed settings
#
# If scripts are blocked, run once:  Set-ExecutionPolicy -Scope CurrentUser RemoteSigned

param(
    [string]$Project = "",
    [string]$InitProject = "",
    [switch]$SkipZed
)

$ErrorActionPreference = "Stop"
$RepoDir = $PSScriptRoot
$ProjectSkills = @("design-principles", "project-goals", "empirical-research")

function Test-ProjectSkill([string]$Name) {
    return $ProjectSkills -contains $Name
}

function Write-CustomizeHelp([string]$Dest) {
    Write-Host ""
    Write-Host "Customize /design-principles and /project-goals for this project before using them."
    Write-Host "They are templates until you replace the placeholders. In the project, run those"
    Write-Host "two skills; the agent will stop and tailor them with you. /empirical-research then"
    Write-Host "checks new asks against the customized copies."
    Write-Host "Project copies live in $Dest"
}

function Install-ProjectSkills([string]$ProjectDir) {
    if (-not (Test-Path -Path $ProjectDir -PathType Container)) {
        Write-Error "Project directory not found: $ProjectDir"
    }
    $target = Join-Path (Resolve-Path $ProjectDir) ".claude\skills"
    New-Item -ItemType Directory -Force $target | Out-Null
    foreach ($name in $ProjectSkills) {
        $dest = Join-Path $target $name
        if (Test-Path $dest) {
            Write-Host "  skill: $name (already present)"
        } else {
            Copy-Item -Recurse (Join-Path $RepoDir "skills\$name") $dest
            Write-Host "  skill: $name"
        }
    }
    Write-Host "Project skills scaffolded to $target"
    Write-CustomizeHelp $target
}

if ($Project -and $InitProject) {
    Write-Error "Use either -Project or -InitProject, not both."
}

if ($InitProject) {
    Install-ProjectSkills $InitProject
    exit 0
}

# --- Skills ---------------------------------------------------------------
if ($Project) {
    $SkillsTarget = Join-Path (Resolve-Path $Project) ".claude\skills"
} else {
    $SkillsTarget = Join-Path $HOME ".claude\skills"
}
New-Item -ItemType Directory -Force $SkillsTarget | Out-Null

Get-ChildItem (Join-Path $RepoDir "skills") -Directory | ForEach-Object {
    $dest = Join-Path $SkillsTarget $_.Name
    # Keep a project's customized copies of the three project-level skills.
    if ($Project -and (Test-ProjectSkill $_.Name) -and (Test-Path $dest)) {
        Write-Host "  skill: $($_.Name) (kept existing)"
        return
    }
    if (Test-Path $dest) { Remove-Item -Recurse -Force $dest }
    Copy-Item -Recurse $_.FullName $dest
    Write-Host "  skill: $($_.Name)"
}
Write-Host "Skills installed to $SkillsTarget"

# --- User instructions (which-skill-when section, merged into ~/.claude/CLAUDE.md) ---
$ClaudeMd = Join-Path $HOME ".claude\CLAUDE.md"
$ClaudeSrcPath = Join-Path $RepoDir "CLAUDE.md"
$MarkerStart = "<!-- ai-work-station-setup:start -->"
$MarkerEnd = "<!-- ai-work-station-setup:end -->"
New-Item -ItemType Directory -Force (Split-Path $ClaudeMd) | Out-Null
$utf8 = New-Object System.Text.UTF8Encoding $false
$srcText = [IO.File]::ReadAllText($ClaudeSrcPath)
if (-not $srcText.EndsWith("`n")) { $srcText += "`n" }
if (Test-Path $ClaudeMd) {
    $backup = "$ClaudeMd.bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
    Copy-Item $ClaudeMd $backup
    Write-Host "Backed up existing user instructions to $backup"
    $existing = [IO.File]::ReadAllText($ClaudeMd)
    $startIdx = $existing.IndexOf($MarkerStart)
    $endIdx = $existing.IndexOf($MarkerEnd)
    if ($startIdx -ge 0 -and $endIdx -gt $startIdx) {
        $after = $endIdx + $MarkerEnd.Length
        $updated = $existing.Substring(0, $startIdx) + $srcText.TrimEnd("`r", "`n") + $existing.Substring($after)
        if (-not $updated.EndsWith("`n")) { $updated += "`n" }
    } elseif ([string]::IsNullOrEmpty($existing)) {
        $updated = $srcText
    } else {
        if ($existing.EndsWith("`n")) { $sep = "`n" } else { $sep = "`n`n" }
        $updated = $existing + $sep + $srcText
        if (-not $updated.EndsWith("`n")) { $updated += "`n" }
    }
    [IO.File]::WriteAllText($ClaudeMd, $updated, $utf8)
} else {
    [IO.File]::WriteAllText($ClaudeMd, $srcText, $utf8)
}
Write-Host "User instructions merged into $ClaudeMd"

# --- Settings + plugins (merged into ~/.claude/settings.json; Claude installs plugins on next start) ---
$ClaudeSettings = Join-Path $HOME ".claude\settings.json"
$repoSettings = Get-Content -Raw (Join-Path $RepoDir "claude\settings.json") | ConvertFrom-Json
if (Test-Path $ClaudeSettings) {
    Copy-Item $ClaudeSettings "$ClaudeSettings.bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
    $settings = Get-Content -Raw $ClaudeSettings | ConvertFrom-Json
} else {
    New-Item -ItemType Directory -Force (Split-Path $ClaudeSettings) | Out-Null
    $settings = [pscustomobject]@{}
}
# Objects (enabledPlugins, extraKnownMarketplaces) merge one level deep; plain values overwrite.
foreach ($p in $repoSettings.PSObject.Properties) {
    if ($p.Value -is [pscustomobject] -and $settings.($p.Name) -is [pscustomobject]) {
        foreach ($sub in $p.Value.PSObject.Properties) {
            $settings.($p.Name) | Add-Member -NotePropertyName $sub.Name -NotePropertyValue $sub.Value -Force
        }
    } else {
        $settings | Add-Member -NotePropertyName $p.Name -NotePropertyValue $p.Value -Force
    }
}
# WriteAllText: PS 5.1 Set-Content -Encoding utf8 adds a BOM
[IO.File]::WriteAllText($ClaudeSettings, ($settings | ConvertTo-Json -Depth 20))
Write-Host "Settings and plugins merged into $ClaudeSettings"

# --- Zed settings ---------------------------------------------------------
if (-not $SkipZed) {
    $ZedDir = Join-Path $env:APPDATA "Zed"
    $ZedSettings = Join-Path $ZedDir "settings.json"
    New-Item -ItemType Directory -Force $ZedDir | Out-Null

    if (Test-Path $ZedSettings) {
        $backup = "$ZedSettings.bak-$(Get-Date -Format yyyyMMdd-HHmmss)"
        Copy-Item $ZedSettings $backup
        Write-Host "Backed up existing Zed settings to $backup"
    }
    Copy-Item (Join-Path $RepoDir "zed\settings.windows.json") $ZedSettings -Force
    Write-Host "Zed settings installed to $ZedSettings"

    if (-not (Test-Path "C:\Program Files\Git\bin\bash.exe")) {
        Write-Warning "Git Bash not found. Install Git for Windows (https://git-scm.com) or edit terminal.shell in Zed settings."
    }
}

Write-Host ""
Write-Host "Done. Restart Zed, start a Claude Agent thread, and run /login once on this machine."

# --- Project-level skills (customize per repo) -----------------------------
if ($Project) {
    Write-CustomizeHelp $SkillsTarget
} else {
    Write-Host ""
    Write-Host "Project skills: /design-principles, /project-goals, and /empirical-research"
    Write-Host "are templates. Scaffold them into each repo, then customize:"
    Write-Host "  .\install.ps1 -InitProject C:\path\to\repo"
    $cwd = (Get-Location).Path
    $gitDir = Join-Path $cwd ".git"
    if (-not [Console]::IsInputRedirected -and (Test-Path $gitDir) -and ($cwd -ne $RepoDir)) {
        $answer = Read-Host "Scaffold those three skills into ${cwd}? [y/N]"
        if ($answer -eq "y" -or $answer -eq "Y") {
            Install-ProjectSkills $cwd
        }
    }
}
