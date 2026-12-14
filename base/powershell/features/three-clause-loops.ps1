function Get-SumPowersBelow {
    param([int]$Limit)

    $total = 0
    for ($power = 1; $power -lt $Limit; $power *= 2) {
        $total += $power
    }
    return $total
}

Get-SumPowersBelow 100
Get-SumPowersBelow 10
