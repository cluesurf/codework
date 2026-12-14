ImmutabilityDemo() : tuple(int, int, int) =
    # Plain bindings are immutable by default.
    Base : int = 10
    Next : int = Base + 5

    # Mutable state requires explicit var and set updates.
    var Count : int = 0
    set Count += 1
    set Count += 1
    (Base, Next, Count)
