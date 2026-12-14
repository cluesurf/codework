Object subclass: Parity [
    Parity class >> labelFor: number [
        | label |
        label := number even
            ifTrue: [ 'even' ]
            ifFalse: [ 'odd' ].
        ^label
    ]
]

Eval [
    Transcript show: (Parity labelFor: 4); cr.
    Transcript show: (Parity labelFor: 7); cr.
]
