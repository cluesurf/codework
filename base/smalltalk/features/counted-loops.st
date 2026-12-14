Object subclass: SumSquares [
    SumSquares class >> from: start to: finish [
        | total |
        total := 0.
        start to: finish by: 1 do: [ :index |
            total := total + (index * index).
        ].
        ^total
    ]
]

Eval [
    Transcript show: (SumSquares from: 1 to: 5) printString; cr.
    Transcript show: (SumSquares from: 1 to: 3) printString; cr.
]
