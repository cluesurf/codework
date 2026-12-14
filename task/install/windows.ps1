# Shared Windows package helpers and transparent command table for task/install.ps1.
# Reads base/toolchains.json natively via ConvertFrom-Json and prints every command with "  > ...".

function Test-ProgramAvailable {
    param([string]$ProgramName)
    if ([string]::IsNullOrWhiteSpace($ProgramName)) { return $false }
    return $null -ne (Get-Command -Name $ProgramName -ErrorAction SilentlyContinue)
}

function Get-DetectedWindowsManagers {
    $managers = New-Object System.Collections.Generic.List[string]
    foreach ($candidate in @("winget", "scoop", "choco", "rustup", "cargo", "npm", "pipx", "pip", "dotnet", "opam", "elan", "ghcup")) {
        if (Test-ProgramAvailable $candidate) {
            $managers.Add($candidate)
        }
    }
    return ,$managers.ToArray()
}

function Invoke-TransparentCommand {
    param(
        [string]$Program,
        [string[]]$Arguments = @(),
        [switch]$DryRun
    )
    $rendered = if ($Arguments.Length -gt 0) { "$Program $($Arguments -join ' ')" } else { $Program }
    Write-Host "  > $rendered"
    if ($DryRun) { return 0 }

    $previousPreference = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    & $Program @Arguments
    $exitCode = $LASTEXITCODE
    $ErrorActionPreference = $previousPreference
    return $exitCode
}

function Resolve-WindowsCommand {
    param(
        [object]$Recipe,
        [switch]$Yes
    )
    $packageName = if ($null -ne $Recipe.PSObject.Properties["package"]) { [string]$Recipe.package } else { "" }
    $programName = if ($null -ne $Recipe.PSObject.Properties["program"]) { [string]$Recipe.program } else { "" }
    $extraArguments = if ($null -ne $Recipe.PSObject.Properties["arguments"] -and $null -ne $Recipe.arguments) { @($Recipe.arguments) } else { @() }

    switch ($Recipe.manager) {
        "winget" {
            $arguments = @("install", "--id", $packageName, "--exact")
            if ($Yes) { $arguments += @("--accept-package-agreements", "--accept-source-agreements") }
            return @{ Program = "winget"; Arguments = $arguments + $extraArguments }
        }
        "scoop"  { return @{ Program = "scoop";  Arguments = @("install", $packageName) + $extraArguments } }
        "choco"  {
            $arguments = if ($Yes) { @("install", "-y", $packageName) } else { @("install", $packageName) }
            return @{ Program = "choco"; Arguments = $arguments + $extraArguments }
        }
        "rustup"  { return @{ Program = "rustup"; Arguments = @("toolchain", "install", $packageName) + $extraArguments } }
        "cargo"   { return @{ Program = "cargo";  Arguments = @("install", $packageName) + $extraArguments } }
        "npm"     { return @{ Program = "npm";    Arguments = @("install", "-g", $packageName) + $extraArguments } }
        "pip"     { return @{ Program = "pip";    Arguments = @("install", "--user", $packageName) + $extraArguments } }
        "pipx"    { return @{ Program = "pipx";   Arguments = @("install", $packageName) + $extraArguments } }
        "dotnet"  { return @{ Program = "dotnet"; Arguments = @("tool", "install", "--global", $packageName) + $extraArguments } }
        "opam"    {
            $arguments = if ($Yes) { @("install", "-y", $packageName) } else { @("install", $packageName) }
            return @{ Program = "opam"; Arguments = $arguments + $extraArguments }
        }
        "elan"    { return @{ Program = "elan";   Arguments = @("toolchain", "install", $packageName) + $extraArguments } }
        "ghcup"   { return @{ Program = "ghcup";  Arguments = @("install", $packageName) + $extraArguments } }
        "command" { return @{ Program = $programName; Arguments = $extraArguments } }
        default   { return @{ Program = $Recipe.manager; Arguments = @($packageName) + $extraArguments } }
    }
}

function Format-WindowsCommand {
    param([hashtable]$CommandParts)
    if ($CommandParts.Arguments.Length -eq 0) { return $CommandParts.Program }
    return "$($CommandParts.Program) $($CommandParts.Arguments -join ' ')"
}

function Invoke-ToolchainProbe {
    param([object]$Entry)
    $probe = @($Entry.probe)
    if ($probe.Length -eq 0) { return $null }
    $probeProgram = [string]$probe[0]
    if (-not (Test-ProgramAvailable $probeProgram)) { return $null }

    $probeArguments = if ($probe.Length -gt 1) { @($probe[1..($probe.Length - 1)]) } else { @() }
    $allowNonZero = ($null -ne $Entry.PSObject.Properties["probe_allow_nonzero"]) -and [bool]$Entry.probe_allow_nonzero

    $previousPreference = $ErrorActionPreference
    $ErrorActionPreference = "Continue"
    try {
        $rawOutput = $null | & $probeProgram @probeArguments 2>&1
        $exitCode = $LASTEXITCODE
    } catch {
        $ErrorActionPreference = $previousPreference
        return $null
    }
    $ErrorActionPreference = $previousPreference

    if ($exitCode -ne 0 -and -not $allowNonZero) { return $null }
    foreach ($line in @($rawOutput)) {
        $trimmed = ([string]$line).Trim()
        if (-not [string]::IsNullOrEmpty($trimmed)) {
            if ($trimmed.Length -gt 72) { return $trimmed.Substring(0, 72) }
            return $trimmed
        }
    }
    return "installed"
}

function Select-WindowsRecipe {
    param(
        [object]$Entry,
        [string[]]$AvailableManagers,
        [string]$PreferredManager
    )
    $recipes = if ($null -ne $Entry.PSObject.Properties["windows"] -and $null -ne $Entry.windows) { @($Entry.windows) } else { @() }
    $matching = @($recipes | Where-Object { $PreferredManager -eq "auto" -or $_.manager -eq $PreferredManager })
    $executable = $matching | Where-Object {
        if ($_.manager -eq "command") { Test-ProgramAvailable ([string]$_.program) }
        else { $AvailableManagers -contains $_.manager }
    } | Select-Object -First 1

    return @{
        Selected = $executable
        Fallback = if ($matching.Length -gt 0) { $matching[0] } else { $null }
    }
}
