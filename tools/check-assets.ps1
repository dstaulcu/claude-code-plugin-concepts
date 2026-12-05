#requires -Version 7
<#
.SYNOPSIS
  Checks that every image has a prompt record and lists prompt records still waiting for an image.
#>
$repo = Split-Path $PSScriptRoot -Parent
$imgDir = Join-Path $repo 'images'
$exts = '.png', '.jpg', '.jpeg', '.webp'
$notHistory = { $_.DirectoryName -notmatch '(\\|/)history$' }
$bad = 0
$images = Get-ChildItem $imgDir -Recurse -File | Where-Object $notHistory | Where-Object { $_.Extension.ToLowerInvariant() -in $exts }
foreach ($p in $images) {
  if (-not (Test-Path (Join-Path $p.DirectoryName "$($p.BaseName).prompt.md"))) {
    Write-Warning "Image without prompt record: $($p.FullName.Substring($repo.Length + 1))"; $bad++
  }
}
foreach ($m in Get-ChildItem $imgDir -Recurse -Filter *.prompt.md | Where-Object $notHistory) {
  $name = $m.Name -replace '\.prompt\.md$', ''
  if (-not ($images | Where-Object { $_.DirectoryName -eq $m.DirectoryName -and $_.BaseName -eq $name })) {
    Write-Host "pending image: $($m.FullName.Substring($repo.Length + 1))"
  }
}
exit ($bad -gt 0 ? 1 : 0)
