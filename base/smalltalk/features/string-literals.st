Eval [
    | greeting |
    greeting := 'Hello, "world"', (String with: Character lf).
    Transcript show: greeting.
    Transcript show: greeting size printString; cr.
]
