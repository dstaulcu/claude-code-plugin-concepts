#requires -Version 7
<#
.SYNOPSIS
  Stores a newly rendered image as the current version of a prompt record.
.DESCRIPTION
  Copies -Source to images/<Concept>/<Name>.<ext> (png, jpg, jpeg or webp; the source's format is kept).
  If a current image already exists it is moved to images/<Concept>/history/<Name>-<timestamp>.<ext> first.
  Sets status: done and generated: today in the prompt record, then rebuilds docs/gallery.md.
  With -Embed, also turns the "Diagram pending" note for this image into a real embed in the doc named
  by used_in (or updates the extension of an existing embed).
.EXAMPLE
  pwsh tools/add-image.ps1 -Source ~/Downloads/Gemini_Generated.png -Concept ecosystem-overview -Name ecosystem-three-scopes
#>
param(
  [Parameter(Mandatory)][string]$Source,
  [Parameter(Mandatory)][string]$Concept,
  [Parameter(Mandatory)][string]$Name,
  [switch]$Embed
)
$ErrorActionPreference = 'Stop'
$exts = '.png', '.jpg', '.jpeg', '.webp'
$repo = Split-Path $PSScriptRoot -Parent
$dir = Join-Path $repo "images/$Concept"
$record = Join-Path $dir "$Name.prompt.md"

if (-not (Test-Path $Source)) { throw "Source not found: $Source" }
$ext = [IO.Path]::GetExtension($Source).ToLowerInvariant()
if ($ext -notin $exts) { throw "Unsupported format '$ext'. Use: $($exts -join ', ')" }
if (-not (Test-Path $record)) { throw "No prompt record at images/$Concept/$Name.prompt.md. Create it from prompts/_template.prompt.md first." }
$dest = Join-Path $dir "$Name$ext"

# archive whatever is current (any supported format)
$current = Get-ChildItem $dir -File | Where-Object { $_.BaseName -eq $Name -and $_.Extension.ToLowerInvariant() -in $exts }
foreach ($c in $current) {
  $hist = Join-Path $dir 'history'
  New-Item -ItemType Directory -Force $hist | Out-Null
  $stamp = $c.LastWriteTime.ToString('yyyyMMdd-HHmmss')
  $archive = Join-Path $hist "$Name-$stamp$($c.Extension)"
  $n = 2
  while (Test-Path $archive) { $archive = Join-Path $hist "$Name-$stamp-$n$($c.Extension)"; $n++ }
  Move-Item $c.FullName $archive
  Write-Host "archived previous -> $($archive.Substring($repo.Length + 1))"
}
Copy-Item $Source $dest
Write-Host "stored         -> $($dest.Substring($repo.Length + 1))"

$t = Get-Content $record -Raw -Encoding utf8
$t = [regex]::Replace($t, '(?m)^status:.*$', 'status: done')
$t = [regex]::Replace($t, '(?m)^generated:.*$', "generated: $(Get-Date -Format 'yyyy-MM-dd')")
[IO.File]::WriteAllText($record, $t, [Text.UTF8Encoding]::new($false))

& (Join-Path $PSScriptRoot 'build-gallery.ps1')

if ($Embed) {
  $used = [regex]::Match($t, '(?m)^used_in:[ \t]*(\S+)').Groups[1].Value
  $doc = if ($used) { Join-Path $repo $used } else { '' }
  if (-not $doc -or -not (Test-Path $doc)) { Write-Warning "used_in not set or file missing ('$used'); embed by hand." }
  else {
    $d = Get-Content $doc -Raw -Encoding utf8; $orig = $d
    $c = [regex]::Escape($Concept); $n = [regex]::Escape($Name)
    $pending = "(?m)> _Diagram pending:[^\r\n]*\r?\n\r?\n<!-- !\[([^\]]*)\]\(\.\./images/$c/$n\.[a-z]+\) -->"
    $existing = "\(\.\./images/$c/$n\.(png|jpg|jpeg|webp)\)"
    $link = "../images/$Concept/$Name$ext"
    if ($d -match $pending) {
      $d = [regex]::Replace($d, $pending, { param($m) "![$($m.Groups[1].Value)]($link)`n`n*Prompt: [$Name.prompt.md](../images/$Concept/$Name.prompt.md)*" })
      Write-Host "embedded       -> $used"
    } elseif ($d -match $existing) {
      $d = [regex]::Replace($d, $existing, "($link)")
      Write-Host "embed updated  -> $used"
    } else { Write-Warning "No pending note or embed for $Name in $used; embed by hand." }
    if ($d -ne $orig) { [IO.File]::WriteAllText($doc, $d, [Text.UTF8Encoding]::new($false)) }
  }
} else {
  Write-Host "Reminder: embed images/$Concept/$Name$ext in the doc named by used_in (or re-run with -Embed)."
}
