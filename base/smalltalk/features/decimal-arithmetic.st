Eval [
    | sum exact total |
    sum := 0.1s2 + 0.2s2.
    exact := sum = 0.3s2.
    total := 19.99s2 * 3.
    Transcript show: exact printString; cr.
    Transcript show: total printString; cr.
]
