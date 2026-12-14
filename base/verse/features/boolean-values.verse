EvaluateFlags() : tuple(logic, logic, logic) =
    IsReady : logic = true
    HasError : logic = false
    CanProceed := if (IsReady? and not HasError?) then true else false
    Blocked := if (not IsReady? or HasError?) then true else false
    CompareFalse := if (false? or 3 > 5) then true else false
    # Integers like 1 cannot be used directly where logic is expected.
    (CanProceed, Blocked, CompareFalse)
