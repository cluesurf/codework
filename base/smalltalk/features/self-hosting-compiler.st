"Smalltalk compilers (STInST in GNU Smalltalk, OpalCompiler in Pharo) are written in Smalltalk."
Eval [
    | source parser ast stage2 stage3 |
    PackageLoader fileInPackage: 'Parser'.
    source := 'double: n ^n * 2'.
    parser := STInST.RBParser new.
    ast := STInST.RBParser parseMethod: source.
    stage2 := STInST.STCompiler
        compile: ast
        asMethodOf: Object
        classified: 'demo'
        parser: parser
        environment: Smalltalk.
    stage3 := STInST.STCompiler
        compile: ast
        asMethodOf: Object
        classified: 'demo'
        parser: parser
        environment: Smalltalk.
    Transcript show: (stage2 bytecodes = stage3 bytecodes) printString; cr.
]
