Eval [
    Transcript show: (7 // 2) printString; cr.
    Transcript show: (-7 // 2) printString; cr.
    Transcript show: (-7 // -2) printString; cr.
    "Compare floor division (-7 // 2 = -4) against truncation toward zero (-7 quo: 2 = -3)."
    Transcript show: (-7 quo: 2) printString; cr.
]
