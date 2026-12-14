var probeCount := 0
def probeSideEffect() :boolean {
    probeCount += 1
    return true
}

def safeDivides(divisor :int, dividend :int) :boolean {
    return divisor != 0 && (dividend % divisor == 0)
}

def divOk := safeDivides(0, 10)
def orOk := true || probeSideEffect()
println([divOk, orOk, probeCount])
