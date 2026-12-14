"Under OpenSmalltalk Cog/Spur JIT VMs, hot loops tier up to native machine code."
Object subclass: HotLoop [
    HotLoop class >> sumStep: limit [
        | total |
        total := 0.
        1 to: limit do: [ :index |
            total := total + index.
        ].
        ^total
    ]
]

Eval [
    | warmup timed |
    warmup := HotLoop sumStep: 100000.
    timed := HotLoop sumStep: 100000.
    Transcript show: timed printString; cr.
]
