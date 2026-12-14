Object subclass: MatrixMultiplication [
    MatrixMultiplication class >> parseInteger: aString [
        | value idx len ch |
        len := aString size.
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

    MatrixMultiplication class >> parseFloat: aString [
        | len idx neg intPart fracPart fracScale seenDot ch expNeg expVal expIdx val |
        len := aString size.
        idx := 1.
        neg := false.
        (idx <= len and: [ (aString at: idx) = $- ]) ifTrue: [
            neg := true.
            idx := idx + 1.
        ] ifFalse: [
            (idx <= len and: [ (aString at: idx) = $+ ]) ifTrue: [
                idx := idx + 1.
            ].
        ].

        intPart := 0.
        fracPart := 0.
        fracScale := 1.
        seenDot := false.

        [ idx <= len ] whileTrue: [
            ch := (aString at: idx) value.
            (ch = 101 or: [ ch = 69 ]) ifTrue: [
                idx := idx + 1.
                expNeg := false.
                (idx <= len and: [ (aString at: idx) = $- ]) ifTrue: [
                    expNeg := true.
                    idx := idx + 1.
                ] ifFalse: [
                    (idx <= len and: [ (aString at: idx) = $+ ]) ifTrue: [
                        idx := idx + 1.
                    ].
                ].
                expVal := 0.
                expIdx := idx.
                [ expIdx <= len ] whileTrue: [
                    ch := (aString at: expIdx) value.
                    (ch >= 48 and: [ ch <= 57 ]) ifTrue: [
                        expVal := expVal * 10 + (ch - 48).
                    ].
                    expIdx := expIdx + 1.
                ].
                val := ((intPart * fracScale + fracPart) asFloat) / (fracScale asFloat).
                expNeg
                    ifTrue: [ val := val / ((10 raisedTo: expVal) asFloat) ]
                    ifFalse: [ val := val * ((10 raisedTo: expVal) asFloat) ].
                neg ifTrue: [ val := val negated ].
                ^val
            ].
            ch = 46 ifTrue: [
                seenDot := true.
            ] ifFalse: [
                (ch >= 48 and: [ ch <= 57 ]) ifTrue: [
                    seenDot ifTrue: [
                        fracPart := fracPart * 10 + (ch - 48).
                        fracScale := fracScale * 10.
                    ] ifFalse: [
                        intPart := intPart * 10 + (ch - 48).
                    ].
                ].
            ].
            idx := idx + 1.
        ].

        val := ((intPart * fracScale + fracPart) asFloat) / (fracScale asFloat).
        neg ifTrue: [ val := val negated ].
        ^val
    ]

    MatrixMultiplication class >> formatFixed: aFloat decimals: aDecimals [
        | neg absVal scale scaled intPart fracPart fracStr |
        neg := aFloat < 0.0.
        absVal := aFloat abs.
        scale := 10 raisedTo: aDecimals.
        scaled := (absVal * (scale asFloat) + 0.5) truncated.
        scaled = 0 ifTrue: [ neg := false ].
        intPart := scaled // scale.
        fracPart := scaled \\ scale.
        fracStr := fracPart printString.
        [ fracStr size < aDecimals ] whileTrue: [
            fracStr := '0', fracStr.
        ].
        ^neg
            ifTrue: [ '-', intPart printString, '.', fracStr ]
            ifFalse: [ intPart printString, '.', fracStr ]
    ]

    MatrixMultiplication class >> nextTokenFrom: content state: posArray [
        | len pos start |
        len := content size.
        pos := posArray at: 1.
        [ pos <= len and: [ (content at: pos) value <= 32 ] ] whileTrue: [
            pos := pos + 1.
        ].
        pos > len ifTrue: [
            posArray at: 1 put: pos.
            ^nil
        ].
        start := pos.
        [ pos <= len and: [ (content at: pos) value > 32 ] ] whileTrue: [
            pos := pos + 1.
        ].
        posArray at: 1 put: pos.
        ^content copyFrom: start to: pos - 1
    ]

    MatrixMultiplication class >> run [
        | args inputPath stream content posState nTok n count a b c idx i k j iRow kRow aik trace sum mid c00 cmid clast |
        args := Smalltalk arguments.
        args size < 1 ifTrue: [
            stderr nextPutAll: 'Usage: main.st <input_file>'; nl; flush.
            ObjectMemory quit: 1.
        ].

        inputPath := args at: 1.
        stream := FileStream open: inputPath mode: FileStream read.
        content := stream contents.
        stream close.

        posState := Array with: 1.
        nTok := self nextTokenFrom: content state: posState.
        nTok isNil ifTrue: [
            stderr nextPutAll: 'Empty matrix file'; nl; flush.
            ObjectMemory quit: 1.
        ].

        n := self parseInteger: nTok.
        count := n * n.
        a := Array new: count.
        b := Array new: count.
        c := Array new: count withAll: 0.0.

        idx := 1.
        [ idx <= count ] whileTrue: [
            a at: idx put: (self parseFloat: (self nextTokenFrom: content state: posState)).
            idx := idx + 1.
        ].
        idx := 1.
        [ idx <= count ] whileTrue: [
            b at: idx put: (self parseFloat: (self nextTokenFrom: content state: posState)).
            idx := idx + 1.
        ].

        i := 0.
        [ i < n ] whileTrue: [
            iRow := i * n + 1.
            k := 0.
            [ k < n ] whileTrue: [
                aik := a at: iRow + k.
                kRow := k * n + 1.
                j := 0.
                [ j < n ] whileTrue: [
                    idx := iRow + j.
                    c at: idx put: (c at: idx) + (aik * (b at: kRow + j)).
                    j := j + 1.
                ].
                k := k + 1.
            ].
            i := i + 1.
        ].

        trace := 0.0.
        i := 0.
        [ i < n ] whileTrue: [
            trace := trace + (c at: i * n + i + 1).
            i := i + 1.
        ].

        sum := 0.0.
        idx := 1.
        [ idx <= count ] whileTrue: [
            sum := sum + (c at: idx).
            idx := idx + 1.
        ].

        mid := n // 2.
        c00 := c at: 1.
        cmid := c at: mid * n + mid + 1.
        clast := c at: count.

        stdout
            nextPutAll: 'size ';
            print: n;
            nl;
            nextPutAll: 'trace ';
            nextPutAll: (self formatFixed: trace decimals: 6);
            nl;
            nextPutAll: 'sum ';
            nextPutAll: (self formatFixed: sum decimals: 6);
            nl;
            nextPutAll: 'corners ';
            nextPutAll: (self formatFixed: c00 decimals: 6);
            nextPut: $ ;
            nextPutAll: (self formatFixed: cmid decimals: 6);
            nextPut: $ ;
            nextPutAll: (self formatFixed: clast decimals: 6);
            nl;
            flush.
    ]
]

Eval [
    MatrixMultiplication run.
]
