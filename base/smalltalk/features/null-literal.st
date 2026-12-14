Object subclass: DisplayHelper [
    DisplayHelper class >> displayName: nickname [
        ^nickname
            ifNil: [ 'guest' ]
            ifNotNil: [ nickname ]
    ]
]

Eval [
    | nickname |
    nickname := nil.
    Transcript show: (DisplayHelper displayName: nickname); cr.
    Transcript show: (DisplayHelper displayName: 'Ada'); cr.
]
