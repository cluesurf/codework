Object subclass: WordFrequency [
    WordFrequency class >> parseInteger: aString [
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

    WordFrequency class >> run [
        | args inputPath topN stream content len counts total buf bufCap bufLen newBuf i b word prev sorted limit idx assoc |
        args := Smalltalk arguments.
        args size < 1 ifTrue: [
            stderr nextPutAll: 'Usage: main.st <input_file> [top_n]'; nl; flush.
            ObjectMemory quit: 1.
        ].

        inputPath := args at: 1.
        topN := args size >= 2
            ifTrue: [ self parseInteger: (args at: 2) ]
            ifFalse: [ 10 ].

        stream := FileStream open: inputPath mode: FileStream read.
        content := stream contents.
        stream close.

        counts := Dictionary new.
        total := 0.
        bufCap := 64.
        buf := String new: bufCap.
        bufLen := 0.
        len := content size.
        i := 1.

        [ i <= len ] whileTrue: [
            b := (content at: i) value.
            (b >= 65 and: [ b <= 90 ]) ifTrue: [
                bufLen = bufCap ifTrue: [
                    bufCap := bufCap * 2.
                    newBuf := String new: bufCap.
                    newBuf replaceFrom: 1 to: bufLen with: buf startingAt: 1.
                    buf := newBuf.
                ].
                bufLen := bufLen + 1.
                buf at: bufLen put: (Character value: b + 32).
            ] ifFalse: [
                (b >= 97 and: [ b <= 122 ]) ifTrue: [
                    bufLen = bufCap ifTrue: [
                        bufCap := bufCap * 2.
                        newBuf := String new: bufCap.
                        newBuf replaceFrom: 1 to: bufLen with: buf startingAt: 1.
                        buf := newBuf.
                    ].
                    bufLen := bufLen + 1.
                    buf at: bufLen put: (Character value: b).
                ] ifFalse: [
                    bufLen > 0 ifTrue: [
                        word := buf copyFrom: 1 to: bufLen.
                        bufLen := 0.
                        prev := counts at: word ifAbsent: [ 0 ].
                        counts at: word put: prev + 1.
                        total := total + 1.
                    ].
                ].
            ].
            i := i + 1.
        ].

        bufLen > 0 ifTrue: [
            word := buf copyFrom: 1 to: bufLen.
            prev := counts at: word ifAbsent: [ 0 ].
            counts at: word put: prev + 1.
            total := total + 1.
        ].

        sorted := SortedCollection sortBlock: [ :a :b |
            a value = b value
                ifTrue: [ a key <= b key ]
                ifFalse: [ a value > b value ]
        ].
        counts associationsDo: [ :each | sorted add: each ].

        limit := topN min: sorted size.
        idx := 1.
        [ idx <= limit ] whileTrue: [
            assoc := sorted at: idx.
            stdout
                nextPutAll: assoc key;
                nextPut: $ ;
                print: assoc value;
                nl.
            idx := idx + 1.
        ].

        stdout
            nextPutAll: 'total ';
            print: total;
            nextPutAll: ' unique ';
            print: counts size;
            nl;
            flush.
    ]
]

Eval [
    WordFrequency run.
]
