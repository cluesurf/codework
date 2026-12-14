def ends-sum [xs: list<int>]: nothing -> int {
  match $xs {
    [] => 0
    [$only] => $only
    [$first, ..$rest] => ($first + ($rest | last))
  }
}

print (ends-sum [10, 20, 30, 5])
print (ends-sum [9])
print (ends-sum [])
