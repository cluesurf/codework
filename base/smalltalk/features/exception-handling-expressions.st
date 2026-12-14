Object subclass: SafeParser [
    SafeParser class >> parseStrictInteger: text [
        | result |
        text isEmpty ifTrue: [ Error signal: 'empty input' ].
        text do: [ :ch | ch isDigit ifFalse: [ Error signal: 'invalid digit' ] ].
        result := text asInteger.
        ^result
    ]

    SafeParser class >> parse: text orDefault: fallback [
        ^[ self parseStrictInteger: text ]
            on: Error
            do: [ :failure | fallback ]
    ]
]

Eval [
    Transcript show: (SafeParser parse: '42' orDefault: 0) printString; cr.
    Transcript show: (SafeParser parse: 'bad' orDefault: 0) printString; cr.
]
