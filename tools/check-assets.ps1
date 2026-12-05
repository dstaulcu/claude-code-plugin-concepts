#requires -Version 7
<#
.SYNOPSIS
  Checks that every image has a prompt record and lists prompt records still waiting for an image.
#>
$repo = Split-Path $PSScriptRoot -Parent
$imgDir = Join-Path $repo 'images'
$bad = 0
foreach ($p in Get-ChildItem $imgDir -Recurse -Filter *.png | Where-Object { $_.DirectoryName -notmatch '[\\/]history$' }) {
  if (-not (Test-Path ($p.FullName -replace '\.png$', '.prompt.md'))) {
    Write-Warning "Image without prompt record: $($p.FullName.Substring($repo.Length + 1))"; $bad++
  }
}
foreach ($m in Get-ChildItem $imgDir -Recurse -Filter *.prompt.md | Where-Object { $_.DirectoryName -notmatch '[\\/]history$' }) {
  if (-not (Test-Path ($m.FullName -replace '\.prompt\.md$', '.png'))) {
    Write-Host "pending image: $($m.FullName.Substring($repo.Length + 1))"
  }
}
exit ($bad -gt 0 ? 1 : 0)
