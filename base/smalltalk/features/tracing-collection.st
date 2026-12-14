Object subclass: ChainNode [
    | value next |

    ChainNode class >> value: aValue next: nextNode [
        ^self new initValue: aValue next: nextNode
    ]

    initValue: aValue next: nextNode [
        value := aValue.
        next := nextNode.
    ]

    value [ ^value ]
    next [ ^next ]
    next: nextNode [ next := nextNode ]
]

Eval [
    | tail middle head orphanA orphanB weakOrphans |
    tail := ChainNode value: 'tail' next: nil.
    middle := ChainNode value: 'middle' next: tail.
    head := ChainNode value: 'head' next: middle.

    orphanA := ChainNode value: 'a' next: nil.
    orphanB := ChainNode value: 'b' next: orphanA.
    orphanA next: orphanB.
    weakOrphans := Array with: orphanA with: orphanB.
    weakOrphans makeWeak.

    orphanA := nil.
    orphanB := nil.
    ObjectMemory globalGarbageCollect.

    Transcript show: head next next value; cr.
    Transcript show: (weakOrphans at: 1) printString; cr.
]
