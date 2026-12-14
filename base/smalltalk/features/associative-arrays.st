Eval [
    | scores |
    scores := Dictionary new.
    scores
        at: 'ada' put: 95;
        at: 'lin' put: 88;
        at: 'sam' put: 91.
    scores at: 'lin' put: 92.
    Transcript show: (scores at: 'lin') printString; cr.
    Transcript show: (scores at: 'ada') printString; cr.
]
