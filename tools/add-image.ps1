#requires -Version 7
<#
.SYNOPSIS
  Stores a newly rendered image as the current version of a prompt record.
.DESCRIPTION
  Copies -Source to images/<Concept>/<Name>.png. If a current image already exists it is moved
  to images/<Concept>/history/<Name>-<timestamp>.png first. Sets status: done and generated: today
  in the prompt record, then rebuilds docs/gallery.md.
.EXAMPLE
  pwsh tools/add-image.ps1 -Source ~/Downloads/Gemini_Generated.png -Concept ecosystem-overview -Name ecosystem-three-scopes
#>
param(
  [Parameter(Mandatory)][string]$Source,
  [Parameter(Mandatory)][string]$Concept,
  [Parameter(Mandatory)][string]$Name
)
$ErrorActionPreference = 'Stop'
$repo = Split-Path $PSScriptRoot -Parent
$dir = Join-Path $repo "images/$Concept"
$record = Join-Path $dir "$Name.prompt.md"
$dest = Join-Path $dir "$Name.png"

if (-not (Test-Path $Source)) { throw "Source not found: $Source" }
if ([IO.Path]::GetExtension($Source) -ne '.png') { throw 'Only .png is supported; convert the file first.' }
if (-not (Test-Path $record)) { throw "No prompt record at images/$Concept/$Name.prompt.md. Create it from prompts/_template.prompt.md first." }

if (Test-Path $dest) {
  $hist = Join-Path $dir 'history'
  New-Item -ItemType Directory -Force $hist | Out-Null
  $stamp = (Get-Item $dest).LastWriteTime.ToString('yyyyMMdd-HHmmss')
  $archive = Join-Path $hist "$Name-$stamp.png"
  $n = 2
  while (Test-Path $archive) { $archive = Join-Path $hist "$Name-$stamp-$n.png"; $n++ }
  Move-Item $dest $archive
  Write-Host "archived previous -> $($archive.Substring($repo.Length + 1))"
}
Copy-Item $Source $dest
Write-Host "stored         -> $($dest.Substring($repo.Length + 1))"

$t = Get-Content $record -Raw -Encoding utf8
$t = [regex]::Replace($t, '(?m)^status:.*$', 'status: done')
$t = [regex]::Replace($t, '(?m)^generated:.*$', "generated: $(Get-Date -Format 'yyyy-MM-dd')")
[IO.File]::WriteAllText($record, $t, [Text.UTF8Encoding]::new($false))

& (Join-Path $PSScriptRoot 'build-gallery.ps1')
