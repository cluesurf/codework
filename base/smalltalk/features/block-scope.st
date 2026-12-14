Object subclass: BlockScopeDemo [
    BlockScopeDemo class >> run [
        | total innerTotal |
        total := 10.
        innerTotal := [
            | total |
            total := 25.
            total
        ] value.
        ^Array with: innerTotal with: total
    ]
]

Eval [
    Transcript show: BlockScopeDemo run printString; cr.
]
