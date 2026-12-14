function Get-SumThree {
    param([int]$First, [int]$Second, [int]$Third)
    return $First + $Second + $Third
}

$numbers = @(4, 5, 6)
Get-SumThree @numbers

$otherNumbers = @(10, -3, 2)
Get-SumThree @otherNumbers
