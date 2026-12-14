# Read-only view sum before mutating the owned generic list safely
function Get-SliceSum {
    param([System.Collections.Generic.IReadOnlyList[int]]$Slice)
    $total = 0
    foreach ($value in $Slice) { $total += $value }
    return $total
}

$items = [System.Collections.Generic.List[int]]::new([int[]]@(2, 4, 6))
$total = Get-SliceSum -Slice $items.AsReadOnly()
$items.Add(8)
Write-Output "sum=$total len=$($items.Count)"
