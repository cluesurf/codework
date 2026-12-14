Integer extend [
    divides: dividend [
        ^(dividend \\ self) = 0
    ]

    |? dividend [
        "Binary infix selector checking whether receiver divides dividend."
        ^(dividend \\ self) = 0
    ]
]

Eval [
    Transcript show: (3 divides: 12) printString; cr.
    Transcript show: (5 divides: 12) printString; cr.
    Transcript show: (3 |? 12) printString; cr.
]
