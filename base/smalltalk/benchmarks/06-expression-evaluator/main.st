Error subclass: EvalError [
    | kind |

    EvalError class >> signalKind: aKind [
        ^self new initKind: aKind; signal
    ]

    initKind: aKind [
        kind := aKind.
    ]

    kind [
        ^kind
    ]
]

Object subclass: ExprNode [
    | kind numVal name left right body args |

    ExprNode class >> num: aFloat [
        ^self new initKind: #num num: aFloat name: nil left: nil right: nil body: nil args: nil
    ]

    ExprNode class >> var: aName [
        ^self new initKind: #var num: 0.0 name: aName left: nil right: nil body: nil args: nil
    ]

    ExprNode class >> neg: anExpr [
        ^self new initKind: #neg num: 0.0 name: nil left: anExpr right: nil body: nil args: nil
    ]

    ExprNode class >> bin: op left: aLeft right: aRight [
        ^self new initKind: #bin num: 0.0 name: op left: aLeft right: aRight body: nil args: nil
    ]

    ExprNode class >> let: aName value: aValue body: aBody [
        ^self new initKind: #let num: 0.0 name: aName left: aValue right: nil body: aBody args: nil
    ]

    ExprNode class >> call: aName args: anArgs [
        ^self new initKind: #call num: 0.0 name: aName left: nil right: nil body: nil args: anArgs
    ]

    initKind: aKind num: aNum name: aName left: aLeft right: aRight body: aBody args: anArgs [
        kind := aKind.
        numVal := aNum.
        name := aName.
        left := aLeft.
        right := aRight.
        body := aBody.
        args := anArgs.
    ]

    kind [ ^kind ]
    numVal [ ^numVal ]
    name [ ^name ]
    left [ ^left ]
    right [ ^right ]
    body [ ^body ]
    args [ ^args ]
]

Object subclass: ExpressionEvaluator [
    ExpressionEvaluator class >> trim: aString [
        | len start end |
        len := aString size.
        start := 1.
        [ start <= len and: [ (aString at: start) value <= 32 ] ] whileTrue: [
            start := start + 1.
        ].
        end := len.
        [ end >= start and: [ (aString at: end) value <= 32 ] ] whileTrue: [
            end := end - 1.
        ].
        start > end ifTrue: [ ^'' ].
        ^aString copyFrom: start to: end
    ]

    ExpressionEvaluator class >> isDigit: aCode [
        ^aCode >= 48 and: [ aCode <= 57 ]
    ]

    ExpressionEvaluator class >> isIdent: aString [
        | len ch i |
        len := aString size.
        len = 0 ifTrue: [ ^false ].
        ch := (aString at: 1) value.
        ((ch >= 65 and: [ ch <= 90 ]) or: [ (ch >= 97 and: [ ch <= 122 ]) or: [ ch = 95 ] ])
            ifFalse: [ ^false ].
        i := 2.
        [ i <= len ] whileTrue: [
            ch := (aString at: i) value.
            ((ch >= 65 and: [ ch <= 90 ]) or: [
                (ch >= 97 and: [ ch <= 122 ]) or: [
                    (ch >= 48 and: [ ch <= 57 ]) or: [ ch = 95 ]
                ]
            ]) ifFalse: [ ^false ].
            i := i + 1.
        ].
        ^true
    ]

    ExpressionEvaluator class >> isNumberToken: aString [
        | len idx intDigits fracDigits ch |
        len := aString size.
        len = 0 ifTrue: [ ^false ].
        idx := 1.
        (aString at: 1) = $- ifTrue: [
            idx := 2.
            idx > len ifTrue: [ ^false ].
        ].
        intDigits := 0.
        [ idx <= len and: [ self isDigit: (aString at: idx) value ] ] whileTrue: [
            intDigits := intDigits + 1.
            idx := idx + 1.
        ].
        intDigits = 0 ifTrue: [ ^false ].
        idx > len ifTrue: [ ^true ].
        (aString at: idx) = $. ifFalse: [ ^false ].
        idx := idx + 1.
        fracDigits := 0.
        [ idx <= len and: [ self isDigit: (aString at: idx) value ] ] whileTrue: [
            fracDigits := fracDigits + 1.
            idx := idx + 1.
        ].
        (fracDigits = 0 or: [ idx <= len ]) ifTrue: [ ^false ].
        ^true
    ]

    ExpressionEvaluator class >> parseFloat: aString [
        | len idx neg intPart fracPart fracScale seenDot ch val |
        len := aString size.
        idx := 1.
        neg := false.
        (aString at: 1) = $- ifTrue: [
            neg := true.
            idx := 2.
        ].
        intPart := 0.
        fracPart := 0.
        fracScale := 1.
        seenDot := false.
        [ idx <= len ] whileTrue: [
            ch := (aString at: idx) value.
            ch = 46 ifTrue: [
                seenDot := true.
            ] ifFalse: [
                seenDot ifTrue: [
                    fracPart := fracPart * 10 + (ch - 48).
                    fracScale := fracScale * 10.
                ] ifFalse: [
                    intPart := intPart * 10 + (ch - 48).
                ].
            ].
            idx := idx + 1.
        ].
        val := ((intPart * fracScale + fracPart) asFloat) / (fracScale asFloat).
        neg ifTrue: [ val := val negated ].
        ^val
    ]

    ExpressionEvaluator class >> tokenize: aLine [
        | tokens len i ch start |
        tokens := OrderedCollection new.
        len := aLine size.
        i := 1.
        [ i <= len ] whileTrue: [
            ch := (aLine at: i) value.
            ch <= 32 ifTrue: [
                i := i + 1.
            ] ifFalse: [
                (ch = 40 or: [ ch = 41 ]) ifTrue: [
                    tokens add: (aLine copyFrom: i to: i).
                    i := i + 1.
                ] ifFalse: [
                    start := i.
                    [ i <= len and: [
                        ch := (aLine at: i) value.
                        ch > 32 and: [ ch ~= 40 and: [ ch ~= 41 ] ]
                    ] ] whileTrue: [
                        i := i + 1.
                    ].
                    tokens add: (aLine copyFrom: start to: i - 1).
                ].
            ].
        ].
        ^tokens
    ]

    ExpressionEvaluator class >> parseExprFrom: tokens state: posArray [
        | pos tok head name valExpr bodyExpr args |
        pos := posArray at: 1.
        pos > tokens size ifTrue: [ EvalError signalKind: 'syntax_error' ].
        tok := tokens at: pos.
        posArray at: 1 put: pos + 1.

        tok = ')' ifTrue: [ EvalError signalKind: 'syntax_error' ].
        tok ~= '(' ifTrue: [
            (self isNumberToken: tok) ifTrue: [ ^ExprNode num: (self parseFloat: tok) ].
            (self isIdent: tok) ifTrue: [ ^ExprNode var: tok ].
            EvalError signalKind: 'syntax_error'.
        ].

        pos := posArray at: 1.
        (pos > tokens size or: [ (tokens at: pos) = ')' ]) ifTrue: [
            EvalError signalKind: 'syntax_error'.
        ].
        head := tokens at: pos.
        posArray at: 1 put: pos + 1.

        head = 'let' ifTrue: [
            pos := posArray at: 1.
            pos > tokens size ifTrue: [ EvalError signalKind: 'syntax_error' ].
            name := tokens at: pos.
            posArray at: 1 put: pos + 1.
            (self isIdent: name) ifFalse: [ EvalError signalKind: 'syntax_error' ].
            valExpr := self parseExprFrom: tokens state: posArray.
            bodyExpr := self parseExprFrom: tokens state: posArray.
            pos := posArray at: 1.
            (pos > tokens size or: [ (tokens at: pos) ~= ')' ]) ifTrue: [
                EvalError signalKind: 'syntax_error'.
            ].
            posArray at: 1 put: pos + 1.
            ^ExprNode let: name value: valExpr body: bodyExpr
        ].

        head = 'call' ifTrue: [
            pos := posArray at: 1.
            pos > tokens size ifTrue: [ EvalError signalKind: 'syntax_error' ].
            name := tokens at: pos.
            posArray at: 1 put: pos + 1.
            (self isIdent: name) ifFalse: [ EvalError signalKind: 'syntax_error' ].
            args := OrderedCollection new.
            [ (posArray at: 1) <= tokens size and: [ (tokens at: (posArray at: 1)) ~= ')' ] ] whileTrue: [
                args add: (self parseExprFrom: tokens state: posArray).
            ].
            pos := posArray at: 1.
            (pos > tokens size or: [ (tokens at: pos) ~= ')' ]) ifTrue: [
                EvalError signalKind: 'syntax_error'.
            ].
            posArray at: 1 put: pos + 1.
            ^ExprNode call: name args: args
        ].

        (#('neg' '+' '-' '*' '/') includes: head) ifTrue: [
            args := OrderedCollection new.
            [ (posArray at: 1) <= tokens size and: [ (tokens at: (posArray at: 1)) ~= ')' ] ] whileTrue: [
                args add: (self parseExprFrom: tokens state: posArray).
            ].
            pos := posArray at: 1.
            (pos > tokens size or: [ (tokens at: pos) ~= ')' ]) ifTrue: [
                EvalError signalKind: 'syntax_error'.
            ].
            posArray at: 1 put: pos + 1.
            head = 'neg' ifTrue: [
                args size ~= 1 ifTrue: [ EvalError signalKind: 'arity_mismatch' ].
                ^ExprNode neg: (args at: 1)
            ].
            args size ~= 2 ifTrue: [ EvalError signalKind: 'arity_mismatch' ].
            ^ExprNode bin: head left: (args at: 1) right: (args at: 2)
        ].

        EvalError signalKind: 'syntax_error'.
    ]

    ExpressionEvaluator class >> parseLine: aLine [
        | tokens posArray expr |
        tokens := self tokenize: aLine.
        posArray := Array with: 1.
        expr := self parseExprFrom: tokens state: posArray.
        (posArray at: 1) <= tokens size ifTrue: [ EvalError signalKind: 'syntax_error' ].
        ^expr
    ]

    ExpressionEvaluator class >> ensureFinite: aFloat [
        ((aFloat - aFloat) = 0.0) ifFalse: [
            EvalError signalKind: 'division_by_zero'.
        ].
        ^aFloat
    ]

    ExpressionEvaluator class >> evalExpr: anExpr env: anEnv [
        | kind op l r out val childEnv fnName expectedArity vals |
        kind := anExpr kind.
        kind = #num ifTrue: [ ^anExpr numVal ].
        kind = #var ifTrue: [
            ^anEnv at: anExpr name ifAbsent: [ EvalError signalKind: 'unbound_variable' ]
        ].
        kind = #neg ifTrue: [
            ^(self evalExpr: anExpr left env: anEnv) negated
        ].
        kind = #bin ifTrue: [
            l := self evalExpr: anExpr left env: anEnv.
            r := self evalExpr: anExpr right env: anEnv.
            op := anExpr name.
            op = '+' ifTrue: [ out := l + r ].
            op = '-' ifTrue: [ out := l - r ].
            op = '*' ifTrue: [ out := l * r ].
            op = '/' ifTrue: [
                r = 0.0 ifTrue: [ EvalError signalKind: 'division_by_zero' ].
                out := l / r.
            ].
            ^self ensureFinite: out
        ].
        kind = #let ifTrue: [
            val := self evalExpr: anExpr left env: anEnv.
            childEnv := anEnv copy.
            childEnv at: anExpr name put: val.
            ^self evalExpr: anExpr body env: childEnv
        ].
        kind = #call ifTrue: [
            fnName := anExpr name.
            expectedArity := nil.
            fnName = 'abs' ifTrue: [ expectedArity := 1 ].
            fnName = 'min' ifTrue: [ expectedArity := 2 ].
            fnName = 'max' ifTrue: [ expectedArity := 2 ].
            fnName = 'pow' ifTrue: [ expectedArity := 2 ].
            fnName = 'clamp' ifTrue: [ expectedArity := 3 ].
            expectedArity isNil ifTrue: [ EvalError signalKind: 'unknown_function' ].
            anExpr args size ~= expectedArity ifTrue: [ EvalError signalKind: 'arity_mismatch' ].
            vals := anExpr args collect: [ :arg | self evalExpr: arg env: anEnv ].
            fnName = 'abs' ifTrue: [ out := (vals at: 1) abs ].
            fnName = 'min' ifTrue: [ out := (vals at: 1) min: (vals at: 2) ].
            fnName = 'max' ifTrue: [ out := (vals at: 1) max: (vals at: 2) ].
            fnName = 'pow' ifTrue: [
                out := [ (vals at: 1) raisedTo: (vals at: 2) ]
                    on: Error
                    do: [ :ex | EvalError signalKind: 'division_by_zero' ].
            ].
            fnName = 'clamp' ifTrue: [
                out := ((vals at: 1) max: (vals at: 2)) min: (vals at: 3).
            ].
            ^self ensureFinite: out
        ].
        EvalError signalKind: 'syntax_error'.
    ]

    ExpressionEvaluator class >> formatFixed6: aFloat [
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

    ExpressionEvaluator class >> run [
        | args inputPath stream content len i lineStart lineEnd line trimmed expr val |
        args := Smalltalk arguments.
        args size < 1 ifTrue: [
            stderr nextPutAll: 'Usage: main.st <input_file>'; nl; flush.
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

            trimmed := self trim: line.
            (trimmed size > 0 and: [ (trimmed at: 1) ~= $# ]) ifTrue: [
                [
                    expr := self parseLine: trimmed.
                    val := self evalExpr: expr env: Dictionary new.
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
    ExpressionEvaluator run.
]
