let probeCount = 0

export function probeSideEffect(): boolean {
  probeCount += 1
  return true
}

export function safeDivides(divisor: number, dividend: number): boolean {
  return divisor !== 0 && dividend % divisor === 0
}

const divides = safeDivides(0, 10)
const skipped = true || probeSideEffect()
console.log(divides, skipped, probeCount)
