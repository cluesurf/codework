def sum-all [...values: int]: nothing -> int {
  if ($values | is-empty) {
    0
  } else {
    $values | math sum
  }
}

print (sum-all 1 2 3 4)
print (sum-all)
