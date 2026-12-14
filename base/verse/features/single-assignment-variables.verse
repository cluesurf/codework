VerifySingleAssignment() : tuple(logic, logic) =
    Answer : int = 42
    Consistent := if (Answer = 42) then true else false
    Conflicting := if (Answer = 99) then true else false
    # Attempting `set Answer = 99` is also rejected at compile time.
    (Consistent, Conflicting)
