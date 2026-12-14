function Get-SumPair {
    param([int]$First, [int]$Second)

    $left = $First + 1
    $right = $Second + 1
    return $left + $right
}

Get-SumPair 3 4
Get-SumPair 0 0
