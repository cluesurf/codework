$items = [int[]]@(10, 20, 30, 40, 50)

# Zero-copy view over indices 1..3 ([20, 30, 40]) without allocating a new array.
$slice = [System.ArraySegment[int]]::new($items, 1, 3)

$total = 0
foreach ($value in $slice) {
    $total += $value
}
$total
