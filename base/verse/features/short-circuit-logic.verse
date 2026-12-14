probe_tracker := class:
    var ProbeCount : int = 0

    ProbeSideEffect()<decides><transacts> : void =
        set ProbeCount += 1
        true?

SafeDivides(Divisor : int, Dividend : int) : logic =
    if (Divisor <> 0 and Mod[Dividend, Divisor] = 0):
        true
    else:
        false

RunShortCircuit() : tuple(logic, logic, int) =
    Tracker := probe_tracker{}
    Divided := SafeDivides(0, 10)
    Shorted := if (true? or Tracker.ProbeSideEffect[]) then true else false
    (Divided, Shorted, Tracker.ProbeCount)
