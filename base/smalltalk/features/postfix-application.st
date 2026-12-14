Object subclass: StackEvaluator [
    | values |

    initialize [
        values := OrderedCollection new.
    ]

    push: number [
        values addLast: number.
    ]

    add [
        | right left |
        right := values removeLast.
        left := values removeLast.
        values addLast: left + right.
    ]

    multiply [
        | right left |
        right := values removeLast.
        left := values removeLast.
        values addLast: left * right.
    ]

    top [
        ^values last
    ]

    StackEvaluator class >> computeScaled: first add: second factor: third [
        "Unary operators apply in postfix order after operands on the stack."
        ^self new
            initialize;
            push: first;
            push: second;
            add;
            push: third;
            multiply;
            top
    ]
]

Eval [
    Transcript show: (StackEvaluator computeScaled: 3 add: 4 factor: 5) printString; cr.
    Transcript show: (StackEvaluator computeScaled: 2 add: 6 factor: 3) printString; cr.
]
