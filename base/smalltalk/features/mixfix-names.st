Object subclass: Conditional [
    Conditional class >> if: condition then: trueValue else: falseValue [
        "Keyword messages interleave selector parts with argument slots."
        ^condition
            ifTrue: [ trueValue ]
            ifFalse: [ falseValue ]
    ]
]

Eval [
    Transcript show: (Conditional if: true then: 10 else: 20) printString; cr.
    Transcript show: (Conditional if: false then: 10 else: 20) printString; cr.
]
