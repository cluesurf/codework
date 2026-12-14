function Switch-Values {
    param([ref]$Left, [ref]$Right)

    $temporary = $Left.Value
    $Left.Value = $Right.Value
    $Right.Value = $temporary
}

$alpha = 10
$beta = 25
Switch-Values ([ref]$alpha) ([ref]$beta)
"$alpha, $beta"
