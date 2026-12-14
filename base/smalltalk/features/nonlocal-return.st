Object subclass: Scanner [
    Scanner class >> findNegative: numbers [
        "The caret inside the closure returns directly from findNegative:."
        numbers do: [ :value |
            value < 0 ifTrue: [ ^value ].
        ].
        ^0
    ]
]

Eval [
    Transcript show: (Scanner findNegative: #(4 -3 9)) printString; cr.
    Transcript show: (Scanner findNegative: #(4 2 9)) printString; cr.
]
