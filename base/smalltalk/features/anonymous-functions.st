Object subclass: AdderFactory [
    AdderFactory class >> makeAdder: step [
        ^[ :value | value + step ]
    ]
]

Eval [
    | addFive addTen |
    addFive := AdderFactory makeAdder: 5.
    addTen := AdderFactory makeAdder: 10.
    Transcript show: (addFive value: 7) printString; cr.
    Transcript show: (addTen value: 3) printString; cr.
]
