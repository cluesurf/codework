function sumPowersBelow(limit) {
  let total = 0
  for (let value = 1; value < limit; value *= 2) {
    total += value
  }
  return total
}

console.log(sumPowersBelow(100))
console.log(sumPowersBelow(10))
