Eval [
    | base addBase result |
    base := 10.
    addBase := [ :value | value + base ].
    result := [
        | base |
        base := 100.
        addBase value: 5
    ] value.
    Transcript show: result printString; cr.
]
