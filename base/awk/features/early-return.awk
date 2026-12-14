function first_even(numbers, count,    i, value) {
  for (i = 1; i <= count; i++) {
    value = numbers[i] + 0
    if (value % 2 == 0) {
      return value
    }
  }
  return -1
}

BEGIN {
  firstCount = split("1 3 8 10", first, " ")
  print first_even(first, firstCount)
  secondCount = split("1 3 5", second, " ")
  print first_even(second, secondCount)
}
