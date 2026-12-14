import groovy.transform.Field

@Field int probeCount = 0

boolean safeDivides(int divisor, int dividend) {
    return divisor != 0 && (dividend % divisor == 0)
}

boolean probeSideEffect() {
    probeCount++
    return true
}

assert !safeDivides(0, 10)
assert safeDivides(5, 10)
assert (true || probeSideEffect())
assert probeCount == 0
println([safeDivides(0, 10), probeCount])
