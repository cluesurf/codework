function Get-DigitCount {
    param([int]$Number)

    $remaining = [Math]::Abs($Number)
    $digits = 0

    do {
        $digits++
        $remaining = [int][Math]::Floor($remaining / 10)
    } while ($remaining -gt 0)

    return $digits
}

Get-DigitCount 0
Get-DigitCount 4096
