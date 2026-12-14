Eval [
    | value finalValue |
    value := '42'.
    finalValue := [ :value |
        [ :value | value ] value: value * 2
    ] value: value asInteger.
    Transcript show: finalValue printString; cr.
]
