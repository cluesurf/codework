Integer extend [
    isEvenNumber [
        ^(self \\ 2) = 0
    ]
]

Eval [
    Transcript show: 4 isEvenNumber printString; cr.
    Transcript show: 7 isEvenNumber printString; cr.
]
