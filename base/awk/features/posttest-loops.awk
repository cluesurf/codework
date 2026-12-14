function count_digits(n,    digits) {
  digits = 0
  do {
    digits++
    n = int(n / 10)
  } while (n > 0)
  return digits
}

BEGIN {
  print count_digits(0)
  print count_digits(4096)
}
