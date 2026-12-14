Eval [
    | product mixed |
    product := Compiler evaluate: '6 * 7'.
    "Smalltalk evaluates binary selectors left-to-right, so group multiplication explicitly."
    mixed := Compiler evaluate: '10 + (5 * 2)'.
    Transcript show: product printString; cr.
    Transcript show: mixed printString; cr.
]
