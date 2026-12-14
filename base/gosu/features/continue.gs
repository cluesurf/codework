function sumPositive(items : List<Integer>) : int {
  var total = 0
  for (value in items) {
    if (value < 0) {
      continue
    }
    total += value
  }
  return total
}

print(sumPositive({3, -1, 4, -2, 5}))
print(sumPositive({-5, -1}))
