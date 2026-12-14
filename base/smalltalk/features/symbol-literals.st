Eval [
    | left right paused |
    left := #ready.
    right := #ready.
    paused := #paused.
    Transcript show: (left == right) printString; cr.
    Transcript show: (left == paused) printString; cr.
]
