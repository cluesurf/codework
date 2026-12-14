Object subclass: DynamicDemo [
    DynamicDemo class >> dynamicSequence [
        | slot sumResult lengthResult |
        slot := 10.
        sumResult := slot + 5.
        slot := 'ten'.
        lengthResult := slot size.
        ^Array with: sumResult with: lengthResult
    ]
]

Eval [
    Transcript show: DynamicDemo dynamicSequence printString; cr.
]
