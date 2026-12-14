Object subclass: ClosureFactory [
    ClosureFactory class >> makeAdder: offset [
        ^[ :value | value + offset ]
    ]
]

Eval [
    | addSeven addTen |
    addSeven := ClosureFactory makeAdder: 7.
    addTen := ClosureFactory makeAdder: 10.
    Transcript show: (addSeven value: 5) printString; cr.
    Transcript show: (addTen value: 5) printString; cr.
]
