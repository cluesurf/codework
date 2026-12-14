Object extend [
    assertCondition: conditionBlock message: detail [
        conditionBlock value ifFalse: [ Error signal: 'Assertion failed: ', detail ].
    ]
]

Object subclass: RatioMath [
    RatioMath class >> positiveRatio: numerator over: denominator [
        self assertCondition: [ denominator > 0 ] message: 'denominator must be positive'.
        ^numerator / denominator
    ]
]

Eval [
    Transcript show: (RatioMath positiveRatio: 10 over: 2) printString; cr.
    [ RatioMath positiveRatio: 10 over: 0 ]
        on: Error
        do: [ :failure | Transcript show: failure messageText; cr ].
]
