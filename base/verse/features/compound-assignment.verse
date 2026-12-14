slot_bumper := class:
    var CallCounter : int = 0

    GetIndex() : int =
        set CallCounter += 1
        1

    BumpSlot(InitialCounts : []int) : tuple([]int, int) =
        var Counts : []int = InitialCounts
        if (set Counts[GetIndex()] += 5) {}
        (Counts, CallCounter)

RunCompoundAssignment() : tuple([]int, int) =
    Bumper := slot_bumper{}
    Bumper.BumpSlot(array{10, 20})
