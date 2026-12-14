function Switch-Pair {
    param([int]$First, [int]$Second)

    $First, $Second = $Second, $First
    return @($First, $Second)
}

$swapped = Switch-Pair 1 2
"$($swapped[0]), $($swapped[1])"
