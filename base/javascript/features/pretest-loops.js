function halvings(value) {
  let count = 0
  while (value > 1) {
    value = Math.floor(value / 2)
    count += 1
  }
  return count
}

console.log(halvings(16))
console.log(halvings(1))
