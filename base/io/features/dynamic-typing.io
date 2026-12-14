dynamicSequence := method(
    slot := 10
    sum := slot + 5
    slot = "ten"
    length := slot size
    list(sum, length)
)

dynamicSequence println // list(15, 3)
