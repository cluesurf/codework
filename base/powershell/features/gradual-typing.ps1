function Get-RawValue {
    param($Flag)
    if ($Flag) { return 21 }
    return 'bad'
}

function Get-DoubleCount {
    param([int]$Number)
    return $Number * 2
}

Get-DoubleCount (Get-RawValue $true)

try {
    Get-DoubleCount (Get-RawValue $false)
}
catch {
    "Boundary error: $($_.Exception.Message)"
}
