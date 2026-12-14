function Get-Halvings {
    param([int]$Number)

    $remaining = $Number
    $steps = 0

    while ($remaining -gt 1) {
        $remaining = [int][Math]::Floor($remaining / 2)
        $steps++
    }

    return $steps
}

Get-Halvings 16
Get-Halvings 1
