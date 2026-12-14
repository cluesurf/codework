Eval [
    | resumed |
    Smalltalk at: #SessionCounter put: 42.
    resumed := ObjectMemory snapshot: 'snap.image'.
    resumed ifTrue: [
        Transcript show: (Smalltalk at: #SessionCounter) printString; cr.
    ].
]
