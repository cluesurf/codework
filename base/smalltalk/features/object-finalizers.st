Object subclass: ResourceHandle [
    | cleanupLog |

    ResourceHandle class >> log: aLog [
        ^self new initLog: aLog
    ]

    initLog: aLog [
        cleanupLog := aLog.
        self addToBeFinalized.
    ]

    finalize [
        cleanupLog add: 'released'.
    ]
]

Eval [
    | cleanupLog handle |
    cleanupLog := OrderedCollection new.
    handle := ResourceHandle log: cleanupLog.
    handle := nil.
    ObjectMemory globalGarbageCollect.
    Transcript show: cleanupLog asArray printString; cr.
]
