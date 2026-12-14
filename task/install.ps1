<#
.SYNOPSIS
Windows PowerShell language toolchain installer for codework.

.EXAMPLE
pwsh task/install.ps1 -List
pwsh task/install.ps1 -Check -Name c,rust,go,python,zig
pwsh task/install.ps1 -Name go,rust,zig -DryRun
pwsh task/install.ps1 -All -Yes
#>

[CmdletBinding()]
param(
    [string[]]$Name = @(),
    [string[]]$Language = @(),
    [string[]]$Family = @(),
    [switch]$All,
    [switch]$Check,
    [switch]$List,
    [switch]$DryRun,
    [switch]$Yes,
    [string]$Manager = "auto",
    [switch]$Help
)

Set-StrictMode -Version Latest
$ErrorActionPreference = "Stop"

if ($Help) {
    Write-Host "usage: pwsh task/install.ps1 [-Name go,rust,zig] [-Family systems] [-All] [-Check] [-List] [-DryRun] [-Yes] [-Manager auto|winget|scoop|choco]"
    exit 0
}

$scriptDirectory = Split-Path -Parent $MyInvocation.MyCommand.Path
$repositoryDirectory = Split-Path -Parent $scriptDirectory
. (Join-Path (Join-Path $scriptDirectory "install") "windows.ps1")

$requestedNames = @((@($Name) + @($Language)) | ForEach-Object { $_ -split "," } | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ -ne "" } | Select-Object -Unique)
$requestedFamilies = @($Family | ForEach-Object { $_ -split "," } | ForEach-Object { $_.Trim().ToLowerInvariant() } | Where-Object { $_ -ne "" } | Select-Object -Unique)
$preferredManager = $Manager.Trim().ToLowerInvariant()
if ($preferredManager -eq "chocolatey") { $preferredManager = "choco" }
if ($preferredManager -eq "pip3") { $preferredManager = "pip" }

$selectAll = $All.IsPresent
if ($requestedNames.Length -eq 0 -and $requestedFamilies.Length -eq 0 -and -not $selectAll) {
    if ($Check.IsPresent -or $List.IsPresent) { $selectAll = $true }
    else {
        Write-Host "usage: pwsh task/install.ps1 [-Name go,rust,zig] [-Family systems] [-All] [-Check] [-List] [-DryRun] [-Yes]"
        exit 2
    }
}

$catalogPath = Join-Path (Join-Path $repositoryDirectory "base") "toolchains.json"
$toolchains = @((Get-Content -LiteralPath $catalogPath -Raw -Encoding UTF8 | ConvertFrom-Json).toolchains)
$knownSlugs = @($toolchains | ForEach-Object { $_.slug })
$knownFamilies = @($toolchains | ForEach-Object { $_.family } | Select-Object -Unique)

$invalid = $false
foreach ($slug in $requestedNames) {
    if ($knownSlugs -notcontains $slug) { [Console]::Error.WriteLine("install: unknown language `"$slug`""); $invalid = $true }
}
foreach ($familyName in $requestedFamilies) {
    if ($knownFamilies -notcontains $familyName) { [Console]::Error.WriteLine("install: unknown family `"$familyName`" (available: $($knownFamilies -join ' '))"); $invalid = $true }
}
if ($invalid) { exit 2 }

$availableManagers = Get-DetectedWindowsManagers
$managerBanner = if ($availableManagers.Length -gt 0) { $availableManagers -join ", " } else { "none detected" }
Write-Host "Platform: windows | Package managers: $managerBanner | Preferred: $preferredManager"
Write-Host "Families: $($knownFamilies -join ' ')"
Write-Host ""

$countPresent = 0; $countInstalled = 0; $countPlanned = 0; $countSkipped = 0; $countManual = 0; $countFailed = 0

foreach ($entry in $toolchains) {
    if (-not $selectAll -and ($requestedNames -notcontains $entry.slug) -and ($requestedFamilies -notcontains $entry.family)) { continue }
    $resolved = Select-WindowsRecipe -Entry $entry -AvailableManagers $availableManagers -PreferredManager $preferredManager
    $manualText = if ($null -ne $entry.PSObject.Properties["manual"] -and -not [string]::IsNullOrWhiteSpace([string]$entry.manual)) { [string]$entry.manual } else { "no automated recipe on windows" }

    if ($List.IsPresent -and -not $Check.IsPresent) {
        if ($null -ne $resolved.Selected) {
            $countPlanned += 1
            Write-Host ("  {0,-20} {1,-11} {2}" -f $entry.slug, $entry.family, (Format-WindowsCommand (Resolve-WindowsCommand -Recipe $resolved.Selected -Yes:$Yes)))
        } elseif ($null -ne $resolved.Fallback) {
            $countSkipped += 1
            Write-Host ("  {0,-20} {1,-11} requires {2} ({3})" -f $entry.slug, $entry.family, $resolved.Fallback.manager, (Format-WindowsCommand (Resolve-WindowsCommand -Recipe $resolved.Fallback -Yes:$Yes)))
        } else {
            $countManual += 1
            Write-Host ("  {0,-20} {1,-11} manual: {2}" -f $entry.slug, $entry.family, $manualText)
        }
        continue
    }

    $version = Invoke-ToolchainProbe -Entry $entry
    if ($null -ne $version) {
        $countPresent += 1
        if ($Check.IsPresent) { Write-Host ("  INSTALLED   {0,-20} {1,-11} {2}" -f $entry.slug, $entry.family, $version) }
        else { Write-Host ("  SKIP        {0,-20} already installed ({1})" -f $entry.slug, $version) }
        continue
    }

    if ($null -ne $resolved.Selected) {
        $parts = Resolve-WindowsCommand -Recipe $resolved.Selected -Yes:$Yes
        if ($Check.IsPresent) {
            $countPlanned += 1
            Write-Host ("  MISSING     {0,-20} {1,-11} {2}" -f $entry.slug, $entry.family, (Format-WindowsCommand $parts))
            continue
        }
        if ($DryRun.IsPresent) { Write-Host "  DRY-RUN     $($entry.slug)" } else { Write-Host "  INSTALL     $($entry.slug)" }
        $exitCode = Invoke-TransparentCommand -Program $parts.Program -Arguments $parts.Arguments -DryRun:$DryRun
        if ($exitCode -eq 0) {
            if ($DryRun.IsPresent) { $countPlanned += 1 } else { $countInstalled += 1 }
        } else {
            $countFailed += 1
            [Console]::Error.WriteLine("  FAILED      $($entry.slug) exit code $exitCode")
        }
        continue
    }

    if ($null -ne $resolved.Fallback) {
        $countSkipped += 1
        Write-Host ("  SKIP        {0,-20} requires {1} ({2})" -f $entry.slug, $resolved.Fallback.manager, (Format-WindowsCommand (Resolve-WindowsCommand -Recipe $resolved.Fallback -Yes:$Yes)))
        continue
    }

    $countManual += 1
    Write-Host ("  MANUAL      {0,-20} {1}" -f $entry.slug, $manualText)
}

Write-Host ""
if ($List.IsPresent -and -not $Check.IsPresent) { Write-Host "Summary: $countPlanned installable, $countSkipped skipped/unavailable, $countManual manual" }
elseif ($Check.IsPresent) { Write-Host "Summary: $countPresent installed, $countPlanned missing, $countSkipped skipped/unavailable, $countManual manual" }
elseif ($DryRun.IsPresent) { Write-Host "Dry run summary: $countPresent already present, $countPlanned would install, $countSkipped skipped, $countManual manual" }
else { Write-Host "Summary: $countInstalled installed, $countPresent already present, $countSkipped skipped, $countManual manual, $countFailed failed" }
if ($countFailed -gt 0) { exit 1 }
exit 0
