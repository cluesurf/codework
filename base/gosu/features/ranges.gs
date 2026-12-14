function sumEvenRange(start : int, stop : int, stepSize : int) : int {
  var total = 0
  for (value in (start..stop).step(stepSize)) {
    total += value
  }
  return total
}

print(sumEvenRange(2, 10, 2))
