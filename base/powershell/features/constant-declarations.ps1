Set-Variable -Name MaxRetries -Value 3 -Option Constant

function Get-TotalAttempts {
    param([int]$Extra)
    return $MaxRetries + $Extra
}

Get-TotalAttempts 2
