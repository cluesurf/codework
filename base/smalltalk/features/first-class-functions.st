Object subclass: Pipeline [
    Pipeline class >> applyAll: operations to: initialValue [
        ^operations
            inject: initialValue
            into: [ :accumulator :operation | operation value: accumulator ]
    ]
]

Eval [
    | addOne square operations result |
    addOne := [ :value | value + 1 ].
    square := [ :value | value * value ].
    operations := Array with: addOne with: square.
    result := Pipeline applyAll: operations to: 3.
    Transcript show: result printString; cr.
]
