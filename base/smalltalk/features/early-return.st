Object subclass: Search [
    Search class >> firstEven: numbers [
        numbers do: [ :value |
            value even ifTrue: [ ^value ].
        ].
        ^-1
    ]
]

Eval [
    Transcript show: (Search firstEven: #(1 3 8 10)) printString; cr.
    Transcript show: (Search firstEven: #(1 3 5)) printString; cr.
]
