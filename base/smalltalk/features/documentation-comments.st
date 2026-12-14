Object subclass: MathHelper [
    <comment: 'Arithmetic helpers with structured Smalltalk method documentation.'>

    MathHelper class >> double: number [
        "Return twice the given numeric value.
        Parameters:
            number - an Integer or Float to double.
        Returns:
            Number equal to number * 2."
        ^number * 2
    ]
]

Eval [
    Transcript show: (MathHelper double: 6) printString; cr.
]
