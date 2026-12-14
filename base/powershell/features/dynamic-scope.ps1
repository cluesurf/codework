$scale = 2

function Get-Scaled {
    param([int]$Value)
    return $Value * $scale
}

function Invoke-WithScaleTen {
    param([int]$Value)
    $scale = 10
    return Get-Scaled $Value
}

Get-Scaled 4
Invoke-WithScaleTen 4
