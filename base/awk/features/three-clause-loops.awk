function sum_powers_below(limit,    x, total) {
  total = 0
  for (x = 1; x < limit; x *= 2) {
    total += x
  }
  return total
}

BEGIN {
  print sum_powers_below(100)
  print sum_powers_below(10)
}
