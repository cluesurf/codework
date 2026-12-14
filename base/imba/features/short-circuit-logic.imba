let probeCount = 0

def safeDivides divisor, dividend
	divisor != 0 && (dividend % divisor == 0)

def probeSideEffect
	probeCount += 1
	true

const safe = safeDivides(0, 10)
const skipped = true || probeSideEffect()
console.log(safe, skipped, probeCount)
