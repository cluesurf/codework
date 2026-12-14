Eval [
    | address lines |
    address := 'Line 1
Line 2'.
    lines := address subStrings: Character lf.
    Transcript show: lines size printString; cr.
]
