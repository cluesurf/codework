using { /Verse.org/Simulation }

FastSource()<suspends> : string =
    Sleep(0.01)
    "fast"

SlowSource()<suspends> : string =
    Sleep(1.0)
    "slow"

RaceFirstResult()<suspends> : string =
    # race binds the first completed branch and cancels slower siblings.
    race:
        FastSource()
        SlowSource()
