Object subclass: LiveWorker [
    | count |

    LiveWorker class >> count: initialCount [
        ^self new initCount: initialCount
    ]

    initCount: initialCount [
        count := initialCount.
    ]

    step [
        count := count + 1.
        ^count
    ]
]

Eval [
    | worker |
    worker := LiveWorker count: 5.
    "Replace the method on the live class while preserving existing instance state."
    LiveWorker compile: 'step count := count + 10. ^count'.
    Transcript show: worker step printString; cr.
]
