export function safeDivides(divisor: number, dividend: number): boolean {
  return divisor !== 0 && dividend % divisor === 0
}

let probeCount = 0
export function probeSideEffect(): boolean {
  probeCount += 1
  return true
}

const divisible = safeDivides(0, 10)
const alreadyTrue: boolean = true
const shortCircuited = alreadyTrue || probeSideEffect()
console.log(divisible, shortCircuited, probeCount)
