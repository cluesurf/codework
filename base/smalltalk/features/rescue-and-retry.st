Object subclass: ResilientFetcher [
    ResilientFetcher class >> fetchWithRetry: failOnce [
        | attempts |
        attempts := 0.
        ^[
            (failOnce and: [ attempts = 0 ]) ifTrue: [
                Error signal: 'transient error'.
            ].
            attempts
        ] on: Error do: [ :failure |
            attempts := attempts + 1.
            failure retry.
        ]
    ]
]

Eval [
    Transcript show: (ResilientFetcher fetchWithRetry: true) printString; cr.
    Transcript show: (ResilientFetcher fetchWithRetry: false) printString; cr.
]
