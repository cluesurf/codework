def first-even [numbers: list<int>]: nothing -> int {
  for value in $numbers {
    if ($value mod 2 == 0) {
      return $value
    }
  }
  -1
}

print (first-even [1, 3, 8, 10])
print (first-even [1, 3, 5])
