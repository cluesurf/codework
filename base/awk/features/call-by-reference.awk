# AWK passes scalars by value and arrays by reference, so 1-element arrays emulate refs.
function swapValues(left, right,    saved) {
  saved = left[0]
  left[0] = right[0]
  right[0] = saved
}

BEGIN {
  alpha[0] = 10
  beta[0] = 25
  swapValues(alpha, beta)
  print alpha[0], beta[0]

  first[0] = -1
  second[0] = 4
  swapValues(first, second)
  print first[0], second[0]
}
