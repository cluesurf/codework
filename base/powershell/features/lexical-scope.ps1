# PowerShell resolves variables dynamically by default; GetNewClosure() captures lexical state.
$base = 10
$addBase = {
    param([int]$Value)
    return $Value + $base
}.GetNewClosure()

function Invoke-WithLocalBase {
    param([int]$Value)
    $base = 100
    return & $addBase $Value
}

Invoke-WithLocalBase 5
