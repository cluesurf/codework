function sum_positive(items, count,    i, total) {
  total = 0
  for (i = 1; i <= count; i++) {
    if (items[i] < 0) {
      continue
    }
    total += items[i]
  }
  return total
}

BEGIN {
  firstCount = split("3 -1 4 -2 5", first, " ")
  print sum_positive(first, firstCount)
  secondCount = split("-5 -1", second, " ")
  print sum_positive(second, secondCount)
}
