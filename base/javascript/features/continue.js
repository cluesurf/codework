function sumPositive(items) {
  let total = 0
  for (const value of items) {
    if (value < 0) {
      continue
    }
    total += value
  }
  return total
}

console.log(sumPositive([3, -1, 4, -2, 5]))
console.log(sumPositive([-5, -1]))
