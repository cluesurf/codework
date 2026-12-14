Eval [
    FileStream fileIn: 'code.st'.
]

Object subclass: WordFrequencyCli [
    WordFrequencyCli class >> parseInteger: aString [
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

    WordFrequencyCli class >> run [
        | args inputPath topN stream content result top total unique |
        args := Smalltalk arguments.
        args size < 1 ifTrue: [
            stderr nextPutAll: 'Usage: test.st <input_file> [top_n]'; nl; flush.
            ObjectMemory quit: 1.
        ].

        inputPath := args at: 1.
        topN := args size >= 2
            ifTrue: [ self parseInteger: (args at: 2) ]
            ifFalse: [ 10 ].

        stream := FileStream open: inputPath mode: FileStream read.
        content := stream contents.
        stream close.

        result := WordFrequency countText: content topN: topN.
        top := result at: 1.
        total := result at: 2.
        unique := result at: 3.

        top do: [ :assoc |
            stdout
                nextPutAll: assoc key;
                nextPut: $ ;
                print: assoc value;
                nl.
        ].

        stdout
            nextPutAll: 'total ';
            print: total;
            nextPutAll: ' unique ';
            print: unique;
            nl;
            flush.
    ]
]

Eval [
    WordFrequencyCli run.
]
