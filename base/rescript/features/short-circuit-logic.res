let safeDivides = (divisor: int, dividend: int): bool =>
  divisor != 0 && mod(dividend, divisor) == 0

let probeCount = ref(0)
let probeSideEffect = (): bool => {
  probeCount := probeCount.contents + 1
  true
}

let dividesByZero = safeDivides(0, 10)
let skippedProbe = true || probeSideEffect()

assert(dividesByZero == false)
assert(skippedProbe == true && probeCount.contents == 0)
Console.log((dividesByZero, skippedProbe, probeCount.contents))
