local probeCount = global(int, 0)

terra safeDivides(divisor : int, dividend : int) : bool
    return divisor ~= 0 and (dividend % divisor == 0)
end

terra probeSideEffect() : bool
    probeCount = probeCount + 1
    return true
end

terra demo() : {bool, bool, int}
    var a = safeDivides(0, 10)
    var b = true or probeSideEffect()
    return a, b, probeCount
end

print(demo())
