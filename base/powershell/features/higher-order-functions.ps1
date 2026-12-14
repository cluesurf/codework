function Invoke-Twice {
    param([scriptblock]$Transform, [int]$Value)

    $once = & $Transform $Value
    return & $Transform $once
}

Invoke-Twice { param([int]$x) return $x + 3 } 4
Invoke-Twice { param([int]$x) return $x * 2 } 3
