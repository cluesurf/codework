# Return twice the numeric input value.
function doubleValue(n) {
  return 2 * n # multiply input by 2
}

BEGIN {
  print doubleValue(6)
  print doubleValue(-3)
}
