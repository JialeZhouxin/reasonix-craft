# Copy reasonix-craft skill templates into Reasonix skill dirs.
# Does NOT touch config.toml, .env, or AGENTS.md.
[CmdletBinding()]
param(
  [Parameter(Mandatory = $true)]
  [ValidateSet('global', 'project')]
  [string]$Target,

  [Parameter(Mandatory = $true)]
  [ValidateSet('quantum', 'global', 'all')]
  [string]$Set,

  [string]$ProjectRoot = (Get-Location).Path,
  [string]$Dest,
  [switch]$DryRun
)

$ErrorActionPreference = 'Stop'
$Root = Split-Path -Parent $PSScriptRoot
if (-not $Root) { $Root = Resolve-Path (Join-Path $PSScriptRoot '..') }
$SrcBase = Join-Path $Root 'templates/skills'

function Get-Src([string]$SetName) {
  switch ($SetName) {
    'quantum' { return (Join-Path $SrcBase 'examples/quantum') }
    'global' { return (Join-Path $SrcBase 'global') }
    default { throw "Unknown set: $SetName" }
  }
}

function Get-Dest {
  if ($Dest) { return $Dest }
  switch ($Target) {
    'global' {
      $home = $env:USERPROFILE
      if (-not $home) { $home = $env:HOME }
      return (Join-Path $home '.reasonix/skills')
    }
    'project' { return (Join-Path $ProjectRoot '.reasonix/skills') }
  }
}

function Copy-Set([string]$SetName) {
  $src = Get-Src $SetName
  $destination = Get-Dest
  if (-not (Test-Path $src)) { throw "Missing source: $src" }

  Write-Host "Set: $SetName"
  Write-Host "  from: $src"
  Write-Host "  to:   $destination"

  $dirs = Get-ChildItem -Path $src -Directory -ErrorAction SilentlyContinue
  if ($DryRun) {
    Write-Host '  (dry-run) would copy:'
    foreach ($d in $dirs) { Write-Host "  - $($d.Name)" }
    return
  }

  New-Item -ItemType Directory -Force -Path $destination | Out-Null
  $count = 0
  foreach ($d in $dirs) {
    $name = $d.Name
    $targetDir = Join-Path $destination $name
    if (Test-Path $targetDir) { Remove-Item -Recurse -Force $targetDir }
    Copy-Item -Recurse -Force $d.FullName $targetDir
    Write-Host "  + $name"
    $count++
  }
  if ($count -eq 0) {
    Write-Host "  (no skill directories under $src — ok for empty global placeholder)"
  }
}

switch ($Set) {
  'all' { Copy-Set 'global'; Copy-Set 'quantum' }
  default { Copy-Set $Set }
}

Write-Host 'Done. Rules/MCP still need manual merge — see scripts/install.md'
