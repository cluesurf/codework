function safeDivides(int divisor, int dividend) -> (bool):
    return divisor != 0 && (dividend % divisor == 0)

method probeSideEffect(&int probeCount) -> (bool):
    *probeCount = *probeCount + 1
    return true

public export method test():
    &int probeCount = new 0
    bool a = safeDivides(0, 10)
    bool b = true || probeSideEffect(probeCount)
    assume !a && b && *probeCount == 0
