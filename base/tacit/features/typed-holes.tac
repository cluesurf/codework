unit Holes {
  -- Compiler reports `?hole : Int` with in-scope bindings `f : Int -> Int` and `x : Int`.
  export public apply_twice : (Int -> Int) -> Int -> Int =
    lambda f. lambda x. f (?hole);
}
