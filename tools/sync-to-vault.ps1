#requires -Version 7
<#
.SYNOPSIS
  One-way mirror of docs/, images/ and prompts/ into the Obsidian vault.
.DESCRIPTION
  Dry run by default. Pass -Apply to write. Unchanged files are skipped (content hash),
  so a Drive-synced vault only sees real changes. Nothing is deleted unless -Prune is given.
  In mirrored .md files, Markdown image embeds ![alt](path/name.png) become Obsidian ![[name.png]].
  The vault's readme.md (hand-maintained Tools page) is never touched.
#>
[CmdletBinding()]
param(
  [string]$Vault = $env:OBSIDIAN_VAULT_PATH,
  [string]$Target = '30-Resources\Tools\claude-code-plugin-concepts',
  [switch]$Apply,
  [switch]$Prune
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$dest = Join-Path $Vault $Target
if (-not $Vault) { throw 'Set -Vault or the OBSIDIAN_VAULT_PATH environment variable to your vault folder.' }
if (-not (Test-Path $Vault)) { throw "Vault not found: $Vault" }

# --- orphan check: every .png needs a .prompt.md and vice versa
$imgDir = Join-Path $repo 'images'
$pngs = Get-ChildItem $imgDir -Recurse -Filter *.png -ErrorAction SilentlyContinue
$prompts = Get-ChildItem $imgDir -Recurse -Filter *.prompt.md -ErrorAction SilentlyContinue
foreach ($p in $pngs) {
  if (-not (Test-Path ($p.FullName -replace '\.png$', '.prompt.md'))) { Write-Warning "Image without prompt record: $($p.FullName)" }
}
foreach ($m in $prompts) {
  $png = $m.FullName -replace '\.prompt\.md$', '.png'
  if (-not (Test-Path $png)) { Write-Host "pending image : $($m.FullName.Substring($repo.Length+1))" -ForegroundColor DarkYellow }
}

# --- build the list of (source, destination, content-transform)
$items = foreach ($sub in 'docs', 'images', 'prompts') {
  $root = Join-Path $repo $sub
  if (-not (Test-Path $root)) { continue }
  foreach ($f in Get-ChildItem $root -Recurse -File) {
    [pscustomobject]@{ Src = $f.FullName; Rel = $f.FullName.Substring($repo.Length + 1) }
  }
}

function Get-MirrorBytes([string]$src) {
  if ($src -like '*.md') {
    $t = Get-Content $src -Raw -Encoding utf8
    $t = [regex]::Replace($t, '!\[[^\]]*\]\((?:[^)\s]*/)?([^/)\s]+\.(?:png|jpg|jpeg|gif|webp|svg))\)', '![[$1]]')
    return [Text.UTF8Encoding]::new($false).GetBytes($t)
  }
  return [IO.File]::ReadAllBytes($src)
}
function Get-Hash([byte[]]$b) { [Convert]::ToHexString([Security.Cryptography.SHA256]::HashData($b)) }

$created = 0; $updated = 0; $same = 0
foreach ($i in $items) {
  $out = Join-Path $dest $i.Rel
  $bytes = Get-MirrorBytes $i.Src
  if (-not (Test-Path $out)) { $state = 'create'; $created++ }
  elseif ((Get-Hash $bytes) -ne (Get-Hash ([IO.File]::ReadAllBytes($out)))) { $state = 'update'; $updated++ }
  else { $same++; continue }
  Write-Host ("{0,-7} {1}" -f $state, $i.Rel)
  if ($Apply) {
    New-Item -ItemType Directory -Force (Split-Path $out) | Out-Null
    [IO.File]::WriteAllBytes($out, $bytes)
  }
}

# --- stale vault files (present in vault mirror dirs, gone from repo)
$expected = $items | ForEach-Object { Join-Path $dest $_.Rel }
$stale = foreach ($sub in 'docs', 'images', 'prompts') {
  $d = Join-Path $dest $sub
  if (Test-Path $d) { Get-ChildItem $d -Recurse -File | Where-Object { $_.FullName -notin $expected } }
}
foreach ($s in $stale) {
  if ($Prune -and $Apply) { Remove-Item $s.FullName; Write-Host "deleted $($s.FullName.Substring($dest.Length+1))" }
  else { Write-Host "stale   $($s.FullName.Substring($dest.Length+1))  (use -Prune -Apply to delete)" -ForegroundColor DarkYellow }
}

$mode = if ($Apply) { 'APPLIED' } else { 'DRY RUN' }
Write-Host "$mode : $created create, $updated update, $same unchanged"
