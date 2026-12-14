function factorial(limit) {
  let result = 1n
  for (let step = 2n; step <= limit; step += 1n) {
    result *= step
  }
  return result
}

console.log((2n ** 100n).toString())
console.log(factorial(30n).toString())
