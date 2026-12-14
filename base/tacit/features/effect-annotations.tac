unit Effects {
  -- Pure signature: empty effect row forbids raising DivZero or performing IO.
  export public add_exact : Int -> Int -> Int =
    lambda a. lambda b. @add a b;

  -- Explicit RaisesDivZero effect checked at the unit boundary.
  export public divide_safe : Int -> Int -> Int ! RaisesDivZero =
    lambda a. lambda b.
      if @eq b 0 then @raise DivZero else @div a b;
}
