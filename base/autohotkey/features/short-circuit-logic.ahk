#Requires AutoHotkey v2.0

probeCount := 0

SafeDivides(divisor, dividend) {
    return divisor != 0 && (Mod(dividend, divisor) = 0)
}

ProbeSideEffect() {
    global probeCount
    probeCount += 1
    return true
}

divides := SafeDivides(0, 10)       ; false (no zero division)
skipped := true || ProbeSideEffect() ; true, probeCount remains 0
