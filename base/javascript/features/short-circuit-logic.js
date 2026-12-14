let probeCount = 0

function safeDivides(divisor, dividend) {
  return divisor !== 0 && dividend % divisor === 0
}

function probeSideEffect() {
  probeCount += 1
  return true
}

console.log(safeDivides(0, 10))
console.log(safeDivides(2, 10))
console.log(true || probeSideEffect(), probeCount)
