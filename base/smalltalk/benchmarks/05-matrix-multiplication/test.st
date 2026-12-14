Eval [
    FileStream fileIn: 'code.st'.
]

Object subclass: MatrixMultiplicationCli [
    MatrixMultiplicationCli class >> formatFixed: aFloat decimals: aDecimals [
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

    MatrixMultiplicationCli class >> run [
        | args inputPath stream content res |
        args := Smalltalk arguments.
        args size < 1 ifTrue: [
            stderr nextPutAll: 'Usage: test.st <input_file>'; nl; flush.
            ObjectMemory quit: 1.
        ].

        inputPath := args at: 1.
        stream := FileStream open: inputPath mode: FileStream read.
        content := stream contents.
        stream close.

        res := MatrixMultiplication multiplyFromText: content.
        res isNil ifTrue: [
            stderr nextPutAll: 'Empty matrix file'; nl; flush.
            ObjectMemory quit: 1.
        ].

        stdout
            nextPutAll: 'size ';
            print: (res at: 1);
            nl;
            nextPutAll: 'trace ';
            nextPutAll: (self formatFixed: (res at: 2) decimals: 6);
            nl;
            nextPutAll: 'sum ';
            nextPutAll: (self formatFixed: (res at: 3) decimals: 6);
            nl;
            nextPutAll: 'corners ';
            nextPutAll: (self formatFixed: (res at: 4) decimals: 6);
            nextPut: $ ;
            nextPutAll: (self formatFixed: (res at: 5) decimals: 6);
            nextPut: $ ;
            nextPutAll: (self formatFixed: (res at: 6) decimals: 6);
            nl;
            flush.
    ]
]

Eval [
    MatrixMultiplicationCli run.
]
