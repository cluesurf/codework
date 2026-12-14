Object subclass: PrimeSieve [
    PrimeSieve class >> parseInteger: aString [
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

    PrimeSieve class >> run [
        | args limit isPrime p m count lastPrime sum i |
        args := Smalltalk arguments.
        limit := args size >= 1
            ifTrue: [ self parseInteger: (args at: 1) ]
            ifFalse: [ 1000000 ].

        limit < 2 ifTrue: [
            stdout nextPutAll: '0 0 0'; nl; flush.
            ^self
        ].

        isPrime := ByteArray new: limit withAll: 1.
        isPrime at: 1 put: 0.

        p := 2.
        [ p * p <= limit ] whileTrue: [
            (isPrime at: p) = 1 ifTrue: [
                m := p * p.
                [ m <= limit ] whileTrue: [
                    isPrime at: m put: 0.
                    m := m + p.
                ].
            ].
            p := p + 1.
        ].

        count := 0.
        lastPrime := 0.
        sum := 0.
        i := 2.
        [ i <= limit ] whileTrue: [
            (isPrime at: i) = 1 ifTrue: [
                count := count + 1.
                lastPrime := i.
                sum := sum + i.
            ].
            i := i + 1.
        ].

        stdout
            print: count;
            nextPut: $ ;
            print: lastPrime;
            nextPut: $ ;
            print: sum;
            nl;
            flush.
    ]
]

Eval [
    PrimeSieve run.
]
