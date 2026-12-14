// CUE runs on Go's tracing GC: unreachable hidden cycles are reclaimed while exports survive.
_orphanA: {value: "a", peer: _orphanB}
_orphanB: {value: "b", peer: _orphanA}

_tail:   {value: "tail", next: null}
_middle: {value: "middle", next: _tail}
head:    {value: "head", next: _middle}

tailValue: head.next.next.value // "tail"
