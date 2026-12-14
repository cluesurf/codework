"Interactive GNU Smalltalk REPL session (gst):
    st> x := 21
    21
    st> x * 2
    42"
Eval [
    | workspace |
    workspace := Dictionary new.
    workspace at: #x put: 21.
    Transcript show: ((workspace at: #x) * 2) printString; cr.
]
