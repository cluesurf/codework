Object subclass: Node [
    | value |

    Node class >> value: aValue [
        ^self new initValue: aValue
    ]

    initValue: aValue [
        value := aValue.
    ]

    value [ ^value ]

    = other [
        ^(other isKindOf: Node) and: [ value = other value ]
    ]
]

Eval [
    | first second same |
    first := Node value: 1.
    second := Node value: 1.
    same := first.
    Transcript show: (first = second) printString; cr.
    Transcript show: (first == same) printString; cr.
    Transcript show: (first == second) printString; cr.
]
