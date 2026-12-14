Eval [
    | isReady hasError |
    isReady := true.
    hasError := false.
    Transcript show: (isReady and: [ hasError not ]) printString; cr.
    Transcript show: (isReady not or: [ hasError ]) printString; cr.
    Transcript show: (false or: [ 3 > 5 ]) printString; cr.
    Transcript show: (true isKindOf: Boolean) printString; cr.
    "Integers like 1 are not Booleans and raise MustBeBoolean on ifTrue:."
]
