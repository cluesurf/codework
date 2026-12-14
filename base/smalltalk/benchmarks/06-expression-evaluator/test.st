Eval [
    FileStream fileIn: 'code.st'.
]

Object subclass: ExpressionEvaluatorCli [
    ExpressionEvaluatorCli class >> formatFixed6: aFloat [
        | val neg absVal scale scaled intPart fracPart fracStr |
        val := aFloat abs < 1.0e-12 ifTrue: [ 0.0 ] ifFalse: [ aFloat ].
        neg := val < 0.0.
        absVal := val abs.
        scale := 1000000.
        scaled := (absVal * 1000000.0 + 0.5) truncated.
        scaled = 0 ifTrue: [ neg := false ].
        intPart := scaled // scale.
        fracPart := scaled \\ scale.
        fracStr := fracPart printString.
        [ fracStr size < 6 ] whileTrue: [
            fracStr := '0', fracStr.
        ].
        ^neg
            ifTrue: [ '-', intPart printString, '.', fracStr ]
            ifFalse: [ intPart printString, '.', fracStr ]
    ]

    ExpressionEvaluatorCli class >> run [
        | args inputPath stream content len i lineStart lineEnd line trimmed val |
        args := Smalltalk arguments.
        args size < 1 ifTrue: [
            stderr nextPutAll: 'Usage: test.st <input_file>'; nl; flush.
            ObjectMemory quit: 1.
        ].

        inputPath := args at: 1.
        stream := FileStream open: inputPath mode: FileStream read.
        content := stream contents.
        stream close.

        len := content size.
        i := 1.
        [ i <= len ] whileTrue: [
            lineStart := i.
            [ i <= len and: [ (content at: i) ~= Character lf ] ] whileTrue: [
                i := i + 1.
            ].
            lineEnd := i - 1.
            (lineEnd >= lineStart and: [ (content at: lineEnd) = Character cr ]) ifTrue: [
                lineEnd := lineEnd - 1.
            ].
            line := lineEnd >= lineStart
                ifTrue: [ content copyFrom: lineStart to: lineEnd ]
                ifFalse: [ '' ].
            i := i + 1.

            trimmed := ExpressionEvaluator trim: line.
            (trimmed size > 0 and: [ (trimmed at: 1) ~= $# ]) ifTrue: [
                [
                    val := ExpressionEvaluator evaluateLine: trimmed.
                    stdout
                        nextPutAll: 'ok ';
                        nextPutAll: (self formatFixed6: val);
                        nl.
                ] on: EvalError do: [ :ex |
                    stdout
                        nextPutAll: 'error ';
                        nextPutAll: ex kind;
                        nl.
                ].
            ].
        ].
        stdout flush.
    ]
]

Eval [
    ExpressionEvaluatorCli run.
]
