Eval [
    | binary octal hex |
    binary := 2r101010.
    octal := 8r52.
    hex := 16r2A.
    Transcript show: binary printString; cr.
    Transcript show: (binary = octal and: [ octal = hex ]) printString; cr.
]
