function Get-EvenRangeSum {
    param([int]$Start, [int]$End, [int]$Step)

    $total = 0
    foreach ($value in ($Start..$End | Where-Object { (($_ - $Start) % $Step) -eq 0 })) {
        $total += $value
    }
    return $total
}

Get-EvenRangeSum -Start 2 -End 10 -Step 2
