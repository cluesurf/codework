function Invoke-Clamp {
    param([int]$Value, [int]$Low, [int]$High)

    if ($Value -lt $Low) {
        return $Low
    }
    elseif ($Value -gt $High) {
        return $High
    }
    else {
        return $Value
    }
}

Invoke-Clamp 15 0 10
Invoke-Clamp (-3) 0 10
Invoke-Clamp 7 0 10
