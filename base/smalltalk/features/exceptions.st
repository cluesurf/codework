Error subclass: NonPositiveError []

Object subclass: PositiveParser [
    PositiveParser class >> parsePositive: text [
        | parsed |
        parsed := text asInteger.
        parsed <= 0 ifTrue: [
            NonPositiveError signal: 'Expected positive integer'.
        ].
        ^parsed
    ]

    PositiveParser class >> safePositive: text [
        ^[ self parsePositive: text ]
            on: NonPositiveError
            do: [ :failure | 0 ]
    ]
]

Eval [
    Transcript show: (PositiveParser safePositive: '12') printString; cr.
    Transcript show: (PositiveParser safePositive: '-4') printString; cr.
]
