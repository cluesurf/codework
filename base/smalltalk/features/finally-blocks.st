Object subclass: CleanupRunner [
    CleanupRunner class >> runWithCleanup: shouldFail log: log [
        [
            log add: 'open'.
            shouldFail ifTrue: [ Error signal: 'operation failed' ].
        ] ensure: [
            log add: 'closed'.
        ].
    ]
]

Eval [
    | okLog failLog |
    okLog := OrderedCollection new.
    CleanupRunner runWithCleanup: false log: okLog.
    Transcript show: okLog asArray printString; cr.

    failLog := OrderedCollection new.
    [ CleanupRunner runWithCleanup: true log: failLog ] on: Error do: [ :failure | ].
    Transcript show: failLog asArray printString; cr.
]
