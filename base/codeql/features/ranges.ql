predicate steppedRange(int n) {
  n in [2 .. 10] and
  n % 2 = 0
}

select sum(int n | steppedRange(n) | n)
