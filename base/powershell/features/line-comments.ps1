# Multiplies the input integer by two.
function Get-DoubleValue {
    param([int]$Number)
    return $Number * 2 # double the incoming value
}

Get-DoubleValue 6
Get-DoubleValue (-3)
