Eval [
    | magic |
    magic := #[80 78 71 10].
    Transcript show: magic size printString; cr.
    Transcript show: (magic at: 1) printString; cr.
    Transcript show: (magic at: 2) printString; cr.
    Transcript show: (magic at: 3) printString; cr.
    Transcript show: (magic at: 4) printString; cr.
]
