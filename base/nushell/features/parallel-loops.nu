def parallel-square [xs: list<int>]: nothing -> list<int> {
  $xs | par-each --keep-order {|x| $x * $x }
}

print (parallel-square [1, 2, 3, 4, 5, 6])
print (parallel-square [])
