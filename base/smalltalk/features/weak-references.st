Object subclass: CacheNode [
    | label |

    CacheNode class >> label: text [
        ^self new initLabel: text
    ]

    initLabel: text [
        label := text.
    ]

    label [ ^label ]
]

Eval [
    | strongNode weakBox |
    strongNode := CacheNode label: 'cache'.
    weakBox := Array with: strongNode.
    weakBox makeWeak.
    Transcript show: (weakBox at: 1) label; cr.

    strongNode := nil.
    ObjectMemory globalGarbageCollect.
    Transcript show: (weakBox at: 1) printString; cr.
]
