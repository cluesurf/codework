$addOne = { param([int]$Value) return $Value + 1 }
$square = { param([int]$Value) return $Value * $Value }

function Invoke-AllOperations {
    param([scriptblock[]]$Operations, [int]$InitialValue)

    $current = $InitialValue
    foreach ($operation in $Operations) {
        $current = & $operation $current
    }
    return $current
}

Invoke-AllOperations -Operations @($addOne, $square) -InitialValue 3
