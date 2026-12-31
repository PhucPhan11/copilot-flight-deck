<#
.SYNOPSIS
Installs the harness skills and agents for the current user.

.DESCRIPTION
Copies everything in skills/ and agents/ to the Claude Code user folder, so it
works in every project. Other files in that folder are left alone. If an
installed file differs from this repository, nothing is copied unless -Force
is given. Differences in line endings are ignored.

.EXAMPLE
./install.ps1 -WhatIf
Shows what would be copied without changing anything.

.EXAMPLE
./install.ps1 -Force
Installs, and replaces installed files that differ.
#>
[CmdletBinding(SupportsShouldProcess)]
param(
    # Defaults to CLAUDE_CONFIG_DIR if set, otherwise .claude in the home folder.
    [string]$Destination,

    # Replace installed files that differ from this repository.
    [switch]$Force
)

$ErrorActionPreference = 'Stop'

# Git may check files out with CRLF or LF, so line endings are ignored.
# Latin-1 maps every byte to one character, so no other difference is lost.
function Get-FileContentKey([string]$Path) {
    $latin1 = [Text.Encoding]::GetEncoding(28591)
    $latin1.GetString([IO.File]::ReadAllBytes($Path)).Replace("`r`n", "`n")
}

if (-not $Destination) {
    $Destination = if ($env:CLAUDE_CONFIG_DIR) { $env:CLAUDE_CONFIG_DIR } else { Join-Path $HOME '.claude' }
}
$Destination = $ExecutionContext.SessionState.Path.GetUnresolvedProviderPathFromPSPath($Destination)

$new = @()
$changed = @()
$same = 0

foreach ($folder in 'skills', 'agents') {
    $sourceRoot = Join-Path $PSScriptRoot $folder
    foreach ($file in Get-ChildItem -LiteralPath $sourceRoot -Recurse -File) {
        $relative = Join-Path $folder $file.FullName.Substring($sourceRoot.Length + 1)
        $item = [pscustomobject]@{
            Name   = $relative
            Source = $file.FullName
            Target = Join-Path $Destination $relative
        }
        if (-not (Test-Path -LiteralPath $item.Target)) {
            $new += $item
        }
        elseif ((Get-FileContentKey $item.Source) -cne (Get-FileContentKey $item.Target)) {
            $changed += $item
        }
        else {
            $same++
        }
    }
}

if ($changed -and -not $Force) {
    Write-Host "These installed files differ from this repository:"
    $changed | ForEach-Object { Write-Host "  $($_.Target)" }
    Write-Host "Nothing was copied. Run again with -Force to replace them."
    exit 1
}

$copied = 0
foreach ($item in @($new) + @($changed)) {
    if ($PSCmdlet.ShouldProcess($item.Target, 'Copy')) {
        New-Item -ItemType Directory -Force -Path (Split-Path $item.Target) | Out-Null
        Copy-Item -LiteralPath $item.Source -Destination $item.Target -Force
        Write-Host "Installed $($item.Name)"
        $copied++
    }
}

Write-Host "$copied copied, $same already up to date. Location: $Destination"
