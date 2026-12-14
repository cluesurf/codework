def apply_twice (f : Int -> Int) (x : Int) : Int :=
  -- Kernel reports expected type `Int` with context `f : Int -> Int, x : Int`
  f (?hole)
