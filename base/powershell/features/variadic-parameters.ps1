function Get-SumAll {
    param(
        [Parameter(ValueFromRemainingArguments = $true)]
        [int[]]$Values = @()
    )

    $total = 0
    foreach ($value in $Values) {
        $total += $value
    }
    return $total
}

Get-SumAll 1 2 3 4
Get-SumAll
