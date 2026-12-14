function sumPair(a, b,    left, right) {
  left = a + 1
  right = b + 1
  return left + right
}

BEGIN {
  print sumPair(3, 4)
  print sumPair(0, 0)
}
