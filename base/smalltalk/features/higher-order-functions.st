Object subclass: Combinators [
    Combinators class >> applyTwice: transform to: value [
        ^transform value: (transform value: value)
    ]
]

Eval [
    Transcript show: (Combinators applyTwice: [ :x | x + 3 ] to: 4) printString; cr.
    Transcript show: (Combinators applyTwice: [ :x | x * 2 ] to: 3) printString; cr.
]
