Object subclass: Money [
    | amount |

    Money class >> fromScaled: scaledValue [
        (scaledValue < 0.00s2 or: [ scaledValue > 1000.00s2 ]) ifTrue: [
            Error signal: 'Money out of range 0.00..1000.00'.
        ].
        ^self new initAmount: (ScaledDecimal newFromNumber: scaledValue scale: 2)
    ]

    initAmount: scaledValue [
        amount := scaledValue.
    ]

    amount [ ^amount ]

    + other [
        ^Money fromScaled: amount + other amount
    ]

    * factor [
        ^Money fromScaled: amount * factor
    ]
]

Eval [
    | total doubled |
    total := (Money fromScaled: 12.50s2) + (Money fromScaled: 3.75s2).
    doubled := (Money fromScaled: 10.00s2) * 2.
    Transcript show: total amount printString; cr.
    Transcript show: doubled amount printString; cr.
]
