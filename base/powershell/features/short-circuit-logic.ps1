$script:probeCount = 0

function Test-SafeDivides {
    param([int]$Divisor, [int]$Dividend)
    return ($Divisor -ne 0) -and (($Dividend % $Divisor) -eq 0)
}

function Invoke-ProbeSideEffect {
    $script:probeCount++
    return $true
}

$divides = Test-SafeDivides 0 10
$shortCircuited = $true -or (Invoke-ProbeSideEffect)
"$divides, $shortCircuited, probeCount=$script:probeCount"
