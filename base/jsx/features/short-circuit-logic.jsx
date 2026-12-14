export function safeDivides(divisor, dividend) {
  return divisor !== 0 && dividend % divisor === 0
}

export function shortCircuitCheck() {
  let probeCount = 0
  function probeSideEffect() {
    probeCount += 1
    return true
  }
  const divides = safeDivides(0, 10)
  const skipped = true || probeSideEffect()
  return { divides, skipped, probeCount }
}
