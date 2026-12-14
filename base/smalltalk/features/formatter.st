"Format Smalltalk source cleanly using GNU Smalltalk's built-in RBParser formatter."
Eval [
    | source syntaxTree formatted |
    PackageLoader fileInPackage: 'Parser'.
    source := 'greet:   name  ^''Hello, '',   name, ''!'''.
    syntaxTree := STInST.RBParser parseMethod: source.
    formatted := syntaxTree formattedCode.
    Transcript show: formatted; cr.
]
