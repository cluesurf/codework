CircleArea(Radius : float) : float =
    3.141592653589793 * Radius * Radius

IsNaN(Value : float)<computes><decides> : void =
    Value <> Value

InspectFloats() : tuple(float, float, logic) =
    Area := CircleArea(2.5)
    InfinityVal : float = 1.0 / 0.0
    Indeterminate : float = 0.0 / 0.0
    IndeterminateIsNaN := if (IsNaN[Indeterminate]) then true else false
    (Area, InfinityVal, IndeterminateIsNaN)
