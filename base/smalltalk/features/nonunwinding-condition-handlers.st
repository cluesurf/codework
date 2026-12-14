Notification subclass: LowDiskCondition [
    | freeMegabytes |

    LowDiskCondition class >> freeMegabytes: megabytes [
        ^self new initFreeMegabytes: megabytes; signal
    ]

    initFreeMegabytes: megabytes [
        freeMegabytes := megabytes.
    ]

    freeMegabytes [
        ^freeMegabytes
    ]
]

Object subclass: DiskMonitor [
    DiskMonitor class >> checkDisk: freeMegabytes log: log [
        freeMegabytes < 50 ifTrue: [
            LowDiskCondition freeMegabytes: freeMegabytes.
        ].
        log add: 'continued'.
        ^freeMegabytes
    ]
]

Eval [
    | log remaining |
    log := OrderedCollection new.
    remaining := [ DiskMonitor checkDisk: 12 log: log ]
        on: LowDiskCondition
        do: [ :condition |
            log add: 'warn: ', condition freeMegabytes printString.
            condition resume.
        ].
    Transcript show: log asArray printString; cr.
    Transcript show: remaining printString; cr.
]
