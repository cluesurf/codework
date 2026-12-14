Eval [
    | maskA maskB andVal orVal xorVal notVal |
    maskA := 2r1100.
    maskB := 2r1010.
    andVal := maskA bitAnd: maskB.
    orVal := maskA bitOr: maskB.
    xorVal := maskA bitXor: maskB.
    notVal := maskA bitInvert bitAnd: 2r1111.
    Transcript show: (Array with: andVal with: orVal with: xorVal with: notVal) printString; cr.
]
