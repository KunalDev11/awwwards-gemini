# Install the "awwwards" Agent Skill for Gemini CLI and Google Antigravity.
#
# Usage:
#   .\install.ps1                              # global install for Gemini CLI + Antigravity
#   .\install.ps1 -Target gemini               # global install for Gemini CLI only
#   .\install.ps1 -Target antigravity          # global install for Antigravity only
#   .\install.ps1 -Target project -ProjectDir . # shared project install (.agents\skills\awwwards)

param(
  [ValidateSet('all', 'gemini', 'antigravity', 'project')]
  [string]$Target = 'all',
  [string]$ProjectDir = '.',
  [string]$RepoUrl = $(if ($env:AWWWARDS_GEMINI_REPO) { $env:AWWWARDS_GEMINI_REPO } else { 'https://github.com/KunalDev11/awwwards-gemini.git' })
)

$ErrorActionPreference = 'Stop'

$name = 'awwwards'
$scriptDir = Split-Path -Parent $MyInvocation.MyCommand.Path
$geminiRoot = if ($env:GEMINI_SKILLS_DIR) { $env:GEMINI_SKILLS_DIR } else { Join-Path $env:USERPROFILE '.gemini\skills' }
$antigravityRoot = if ($env:ANTIGRAVITY_SKILLS_DIR) { $env:ANTIGRAVITY_SKILLS_DIR } else { Join-Path $env:USERPROFILE '.gemini\config\skills' }

function Install-FromLocal {
  param([string]$Dest)
  New-Item -ItemType Directory -Force -Path $Dest | Out-Null
  $excluded = @('.git', 'node_modules', 'audit')
  Get-ChildItem -Force -Path $scriptDir | Where-Object {
    $excluded -notcontains $_.Name -and $_.Name -notlike '.tmp-*'
  } | ForEach-Object {
    Copy-Item -Path $_.FullName -Destination $Dest -Recurse -Force
  }
}

function Install-FromGit {
  param([string]$Dest, [string]$Repo)
  if (-not (Get-Command git -ErrorAction SilentlyContinue)) {
    Write-Host '  git is required for remote installation.' -ForegroundColor Red
    exit 1
  }
  if ((Test-Path $Dest) -and -not (Test-Path (Join-Path $Dest '.git'))) {
    Write-Host "  $Dest exists and is not a git checkout." -ForegroundColor Red
    Write-Host '  Move or remove it first, then re-run.'
    exit 1
  }
  if (Test-Path (Join-Path $Dest '.git')) {
    Write-Host "  updating $Dest..."
    git -C $Dest pull --ff-only --quiet
  } else {
    New-Item -ItemType Directory -Force -Path (Split-Path -Parent $Dest) | Out-Null
    Write-Host "  cloning into $Dest..."
    git clone --depth 1 --quiet $Repo $Dest
  }
}

function Install-One {
  param([string]$Dest)
  Write-Host "  awwwards skill -> $Dest"
  $localSkill = Join-Path $scriptDir 'SKILL.md'
  $localCompat = Join-Path $scriptDir 'GEMINI-COMPATIBILITY.md'
  if ((Test-Path $localSkill) -and (Test-Path $localCompat)) {
    Install-FromLocal -Dest $Dest
  } elseif ($RepoUrl) {
    Install-FromGit -Dest $Dest -Repo $RepoUrl
  } else {
    Write-Host '  Run from a local awwwards-gemini checkout or pass -RepoUrl.' -ForegroundColor Red
    exit 1
  }

  foreach ($required in @('SKILL.md', 'GEMINI-COMPATIBILITY.md', 'references', 'assets')) {
    if (-not (Test-Path (Join-Path $Dest $required))) {
      throw "Missing expected path in installed skill: $Dest\$required"
    }
  }
}

Write-Host ''
Write-Host '  awwwards-gemini skill'
Write-Host ''

switch ($Target) {
  'gemini' {
    Install-One -Dest (Join-Path $geminiRoot $name)
  }
  'antigravity' {
    Install-One -Dest (Join-Path $antigravityRoot $name)
  }
  'project' {
    $resolvedProject = (Resolve-Path $ProjectDir).Path
    Install-One -Dest (Join-Path $resolvedProject ".agents\skills\$name")
  }
  'all' {
    Install-One -Dest (Join-Path $geminiRoot $name)
    Install-One -Dest (Join-Path $antigravityRoot $name)
  }
}

Write-Host ''
Write-Host '  Installed successfully.' -ForegroundColor Green
Write-Host ''
Write-Host '  Next:'
Write-Host '  1. Restart Gemini CLI (or run /skills list) and/or reload Antigravity.'
Write-Host '  2. Ask: "Build an Awwwards-level website following all eight phases."'
Write-Host '  3. Ask: "Audit this website against Awwwards criteria."'
Write-Host ''
