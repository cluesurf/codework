Object subclass: SecretCounter [
    | count |

    SecretCounter class >> new [
        ^super new initCount
    ]

    initCount [
        count := 0.
    ]

    next [
        "Instance variables are strictly private to the instance's own methods."
        count := count + 1.
        ^count
    ]
]

Eval [
    | counter |
    counter := SecretCounter new.
    Transcript show: counter next printString; cr.
    Transcript show: counter next printString; cr.
    "Direct external access like (counter count) raises MessageNotUnderstood."
]
