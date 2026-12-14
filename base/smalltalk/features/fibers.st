Eval [
    | fiber firstStep secondStep outputs |
    fiber := Generator on: [ :generator |
        generator yield: 'step1'.
        generator yield: 'step2'.
    ].
    firstStep := fiber next.
    secondStep := fiber next.
    outputs := Array with: firstStep with: secondStep.
    Transcript show: outputs printString; cr.
]
