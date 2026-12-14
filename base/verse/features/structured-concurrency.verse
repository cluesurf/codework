using { /Verse.org/Simulation }

ComputeLeft()<suspends> : int =
    Sleep(0.01)
    2 * 21

ComputeRight()<suspends> : int =
    Sleep(0.01)
    1 + 1

ScopedSum()<suspends> : int =
    Results := sync:
        ComputeLeft()
        ComputeRight()
    Results(0) + Results(1)
