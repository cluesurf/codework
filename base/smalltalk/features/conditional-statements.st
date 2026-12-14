Object subclass: SignLogger [
    SignLogger class >> recordSign: number into: log [
        number > 0
            ifTrue: [ log add: 'pos' ]
            ifFalse: [
                number = 0
                    ifTrue: [ log add: 'zero' ]
                    ifFalse: [ log add: 'neg' ]
            ].
    ]
]

Eval [
    | log |
    log := OrderedCollection new.
    SignLogger recordSign: 4 into: log.
    SignLogger recordSign: 0 into: log.
    SignLogger recordSign: -9 into: log.
    Transcript show: log asArray printString; cr.
]
