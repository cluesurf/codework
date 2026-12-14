Object subclass: BoundsDemo [
    BoundsDemo class >> readAt: numbers zeroBasedIndex: index [
        "Smalltalk arrays are 1-indexed and check bounds on every at: message."
        ^numbers at: index + 1
    ]
]

Eval [
    | numbers |
    numbers := #(10 20 30).
    Transcript show: (BoundsDemo readAt: numbers zeroBasedIndex: 2) printString; cr.
    [ BoundsDemo readAt: numbers zeroBasedIndex: 5 ]
        on: Error
        do: [ :failure | Transcript show: 'bounds error: ', failure messageText; cr ].
]
