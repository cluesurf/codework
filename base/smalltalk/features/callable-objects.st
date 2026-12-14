Object subclass: LinearScale [
    | factor offset |

    LinearScale class >> factor: aFactor offset: anOffset [
        ^self new initFactor: aFactor offset: anOffset
    ]

    initFactor: aFactor offset: anOffset [
        factor := aFactor.
        offset := anOffset.
    ]

    value: input [
        "Implementing value: makes any object callable like a BlockClosure."
        ^(factor * input) + offset
    ]
]

Eval [
    | scale |
    scale := LinearScale factor: 3 offset: 2.
    Transcript show: (scale value: 5) printString; cr.
    Transcript show: (scale value: 0) printString; cr.
]
