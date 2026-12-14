def sum-pair [a: int, b: int]: nothing -> int {
  let left = $a + 1
  let right = $b + 1
  $left + $right
}

# Statement-ending semicolons are optional across line boundaries
# and only required when placing multiple statements on one line.
print (sum-pair 3 4)
print (sum-pair 0 0)
