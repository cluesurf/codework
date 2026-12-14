function Get-DynamicSequence {
    $slot = 10
    $sum = $slot + 5

    $slot = 'ten'
    $length = $slot.Length

    return @($sum, $length)
}

(Get-DynamicSequence) -join ', '
