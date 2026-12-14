vim9script

var probeCount = 0

def SafeDivides(divisor: number, dividend: number): bool
    return divisor != 0 && (dividend % divisor == 0)
enddef

def ProbeSideEffect(): bool
    probeCount += 1
    return true
enddef

var first = SafeDivides(0, 10)
var second = true || ProbeSideEffect()
echo [first, second, probeCount]
