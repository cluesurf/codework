function halvings(n,    steps) {
  steps = 0
  while (n > 1) {
    n = int(n / 2)
    steps++
  }
  return steps
}

BEGIN {
  print halvings(16)
  print halvings(1)
}
