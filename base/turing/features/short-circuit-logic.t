var probeCount : int := 0

function safeDivides (divisor, dividend : int) : boolean
    result divisor not= 0 and (dividend mod divisor = 0)
end safeDivides

function probeSideEffect : boolean
    probeCount := probeCount + 1
    result true
end probeSideEffect

var ok1 : boolean := safeDivides (0, 10)
var ok2 : boolean := true or probeSideEffect
put ok1, " ", ok2, " probeCount=", probeCount
