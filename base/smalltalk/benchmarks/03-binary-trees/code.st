Object subclass: TreeNode [
    | left right |

    TreeNode class >> depth: aDepth [
        aDepth = 0 ifTrue: [ ^self new ].
        ^self new
            setLeft: (self depth: aDepth - 1)
            right: (self depth: aDepth - 1)
    ]

    setLeft: aLeft right: aRight [
        left := aLeft.
        right := aRight.
    ]

    check [
        left isNil ifTrue: [ ^1 ].
        ^1 + left check + right check
    ]
]

Object subclass: BinaryTrees [
    BinaryTrees class >> checkDepth: depth iterations: iterations [
        | total i |
        total := 0.
        i := 1.
        [ i <= iterations ] whileTrue: [
            total := total + (TreeNode depth: depth) check.
            i := i + 1.
        ].
        ^total
    ]
]
