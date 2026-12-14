Object subclass: Halving [
    Halving class >> count: startValue [
        | current steps |
        current := startValue.
        steps := 0.
        [ current > 1 ] whileTrue: [
            current := current // 2.
            steps := steps + 1.
        ].
        ^steps
    ]
]

Eval [
    Transcript show: (Halving count: 16) printString; cr.
    Transcript show: (Halving count: 1) printString; cr.
]
