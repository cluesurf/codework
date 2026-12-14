Eval [
    FileStream fileIn: 'code.st'.
]

Object subclass: BinaryTreesCli [
    BinaryTreesCli class >> parseInteger: aString [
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

    BinaryTreesCli class >> run [
        | args maxDepth minDepth effectiveMax stretchDepth stretchTree longLived depth iterations total |
        args := Smalltalk arguments.
        maxDepth := args size >= 1
            ifTrue: [ self parseInteger: (args at: 1) ]
            ifFalse: [ 14 ].

        minDepth := 4.
        effectiveMax := maxDepth < (minDepth + 2)
            ifTrue: [ minDepth + 2 ]
            ifFalse: [ maxDepth ].
        stretchDepth := effectiveMax + 1.

        stretchTree := TreeNode depth: stretchDepth.
        stdout
            nextPutAll: 'stretch tree of depth ';
            print: stretchDepth;
            nextPut: Character tab;
            nextPutAll: ' check: ';
            print: stretchTree check;
            nl.
        stretchTree := nil.

        longLived := TreeNode depth: effectiveMax.

        depth := minDepth.
        [ depth <= effectiveMax ] whileTrue: [
            iterations := 1 bitShift: (effectiveMax - depth + minDepth).
            total := BinaryTrees checkDepth: depth iterations: iterations.
            stdout
                print: iterations;
                nextPut: Character tab;
                nextPutAll: ' trees of depth ';
                print: depth;
                nextPut: Character tab;
                nextPutAll: ' check: ';
                print: total;
                nl.
            depth := depth + 2.
        ].

        stdout
            nextPutAll: 'long lived tree of depth ';
            print: effectiveMax;
            nextPut: Character tab;
            nextPutAll: ' check: ';
            print: longLived check;
            nl;
            flush.
    ]
]

Eval [
    BinaryTreesCli run.
]
