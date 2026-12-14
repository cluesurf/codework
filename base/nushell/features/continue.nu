def sum-positive [items: list<int>]: nothing -> int {
  mut total = 0
  for item in $items {
    if $item < 0 {
      continue
    }
    $total += $item
  }
  $total
}

print (sum-positive [3, -1, 4, -2, 5])
print (sum-positive [-5, -1])
