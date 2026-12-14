Eval [
    | items middleSlice total |
    items := #(10 20 30 40 50).
    "MappedCollection creates a zero-copy view over indices 2..4 (0-based 1..4)."
    middleSlice := MappedCollection collection: items map: (2 to: 4).
    total := middleSlice inject: 0 into: [ :accumulator :value | accumulator + value ].
    Transcript show: total printString; cr.
]
