probeCount = 0

func probeSideEffect() {
    probeCount = probeCount + 1
    return true
}

func safeDivides(divisor, dividend) {
    return divisor != 0 && (dividend % divisor == 0)
}

divides = safeDivides(0, 10)
skipped = true || probeSideEffect()
print([divides, skipped, probeCount])
