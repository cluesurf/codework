Eval [
    | leftShift arithRight logicalRight |
    leftShift := 3 bitShift: 2.
    arithRight := -16 bitShift: -2.
    logicalRight := (-16 bitAnd: 16rFFFFFFFF) bitShift: -2.
    Transcript show: leftShift printString; cr.
    Transcript show: arithRight printString; cr.
    Transcript show: logicalRight printString; cr.
]
