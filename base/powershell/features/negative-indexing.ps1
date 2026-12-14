function Get-TailPair {
    param([int[]]$Items)
    return @($Items[-1], $Items[-2])
}

(Get-TailPair @(10, 20, 30, 40, 50)) -join ', '
