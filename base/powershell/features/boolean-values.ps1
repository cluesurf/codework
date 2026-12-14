$isReady = $true
$hasError = $false

$canProceed = $isReady -and (-not $hasError)
$isBlocked = (-not $isReady) -or $hasError
$comparison = $false -or (3 -gt 5)
$isBoolType = $true -is [bool]
$intCoerced = [bool]1

"$canProceed, $isBlocked, $comparison, $isBoolType, $intCoerced"
