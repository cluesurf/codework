probeCount = 0

func safeDivides(divisor, dividend)
    return divisor != 0 and (dividend % divisor = 0)

func probeSideEffect()
    probeCount++
    return true

see safeDivides(0, 10) + nl
see (true or probeSideEffect()) + nl
see probeCount + nl
