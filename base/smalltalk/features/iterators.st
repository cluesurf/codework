Object subclass: LazyPipeline [
    LazyPipeline class >> oddSquareSum: items [
        | odds squared sum |
        odds := Generator on: [ :generator |
            items do: [ :value |
                value odd ifTrue: [ generator yield: value ].
            ].
        ].
        squared := Generator on: [ :generator |
            [ odds atEnd ] whileFalse: [
                | value |
                value := odds next.
                generator yield: value * value.
            ].
        ].
        sum := 0.
        [ squared atEnd ] whileFalse: [
            sum := sum + squared next.
        ].
        ^sum
    ]
]

Eval [
    Transcript show: (LazyPipeline oddSquareSum: #(1 2 3 4 5)) printString; cr.
]
