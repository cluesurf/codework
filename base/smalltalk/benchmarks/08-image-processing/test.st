Eval [
    FileStream fileIn: 'code.st'.
]

Object subclass: ImageProcessingCli [
    ImageProcessingCli class >> formatFixed4: aFloat [
        | scale scaled intPart fracPart fracStr |
        scale := 10000.
        scaled := (aFloat * 10000.0 + 0.5) truncated.
        intPart := scaled // scale.
        fracPart := scaled \\ scale.
        fracStr := fracPart printString.
        [ fracStr size < 4 ] whileTrue: [
            fracStr := '0', fracStr.
        ].
        ^intPart printString, '.', fracStr
    ]

    ImageProcessingCli class >> run [
        | args inputPath outputPath outW outH inStream raw res outPixels minU8 maxU8 meanVal sumU8 headerStr outStream |
        args := Smalltalk arguments.
        args size < 4 ifTrue: [
            stderr nextPutAll: 'Usage: test.st <input_ppm> <output_pgm> <out_width> <out_height> [workers]'; nl; flush.
            ObjectMemory quit: 1.
        ].

        inputPath := args at: 1.
        outputPath := args at: 2.
        outW := ImageProcessing parseInteger: (args at: 3).
        outH := ImageProcessing parseInteger: (args at: 4).

        inStream := FileStream open: inputPath mode: FileStream read.
        raw := inStream contents.
        inStream close.

        res := ImageProcessing processRaw: raw outWidth: outW outHeight: outH.
        res isNil ifTrue: [
            stderr nextPutAll: 'Invalid P6 PPM header'; nl; flush.
            ObjectMemory quit: 1.
        ].

        outPixels := res at: 1.
        minU8 := res at: 2.
        maxU8 := res at: 3.
        meanVal := res at: 4.
        sumU8 := res at: 5.

        headerStr := 'P5', (String with: Character lf),
            outW printString, ' ', outH printString, (String with: Character lf),
            '255', (String with: Character lf).
        outStream := FileStream open: outputPath mode: FileStream write.
        outStream nextPutAll: headerStr; nextPutAll: outPixels; flush; close.

        stdout
            nextPutAll: 'dimensions ';
            print: outW;
            nextPut: $x;
            print: outH;
            nextPutAll: ' min ';
            print: minU8;
            nextPutAll: ' max ';
            print: maxU8;
            nextPutAll: ' mean ';
            nextPutAll: (self formatFixed4: meanVal);
            nextPutAll: ' sum ';
            print: sumU8;
            nl;
            flush.
    ]
]

Eval [
    ImageProcessingCli run.
]
