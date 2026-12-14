<#
.SYNOPSIS
    Doubles an integer value.
.PARAMETER Number
    The integer value to multiply by two.
.OUTPUTS
    System.Int32
#>
function Get-Double {
    param([int]$Number)
    return $Number * 2
}

Get-Double 6
(Get-Help Get-Double).Synopsis
