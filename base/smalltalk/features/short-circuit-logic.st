Object subclass: GuardLogic [
    GuardLogic class >> safeDivides: divisor into: dividend [
        ^divisor ~= 0 and: [ (dividend \\ divisor) = 0 ]
    ]
]

Eval [
    | probeCount probeSideEffect skippedOr |
    probeCount := 0.
    probeSideEffect := [
        probeCount := probeCount + 1.
        true
    ].
    Transcript show: (GuardLogic safeDivides: 0 into: 10) printString; cr.
    skippedOr := true or: [ probeSideEffect value ].
    Transcript show: skippedOr printString; cr.
    Transcript show: probeCount printString; cr.
]
