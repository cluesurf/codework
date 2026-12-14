Eval [
    FileStream fileIn: 'code.st'.
]

Object subclass: PrimeSieveCli [
    PrimeSieveCli class >> parseInteger: aString [
        | value idx len ch |
        len := aString size.
        len = 0 ifTrue: [ ^0 ].
        value := 0.
        idx := 1.
        [ idx <= len ] whileTrue: [
            ch := (aString at: idx) value.
            (ch >= 48 and: [ ch <= 57 ]) ifTrue: [
                value := value * 10 + (ch - 48).
            ].
            idx := idx + 1.
        ].
        ^value
    ]

    PrimeSieveCli class >> run [
        | args limit result |
        args := Smalltalk arguments.
        limit := args size >= 1
            ifTrue: [ self parseInteger: (args at: 1) ]
            ifFalse: [ 1000000 ].

        result := PrimeSieve sieve: limit.
        stdout
            print: (result at: 1);
            nextPut: $ ;
            print: (result at: 2);
            nextPut: $ ;
            print: (result at: 3);
            nl;
            flush.
    ]
]

Eval [
    PrimeSieveCli run.
]
