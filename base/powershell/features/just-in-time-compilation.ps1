# PowerShell compiles scriptblocks to .NET IL, which RyuJIT tiers up to native code.
function Get-SumStep {
    param([int]$Limit)

    [long]$total = 0
    for ($value = 1; $value -le $Limit; $value++) {
        $total += $value
    }
    return $total
}

$null = Get-SumStep 1000
Get-SumStep 100000
