function Get-PositiveSum {
    param([int[]]$Items)

    $total = 0
    foreach ($item in $Items) {
        if ($item -lt 0) {
            continue
        }
        $total += $item
    }
    return $total
}

Get-PositiveSum @(3, -1, 4, -2, 5)
Get-PositiveSum @(-5, -1)
