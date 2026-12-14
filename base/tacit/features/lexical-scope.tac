unit Scope {
  private base : Int = 10;

  export public add_base : Int -> Int =
    lambda x. @add x base;

  -- Resolves base from add_base's lexical scope (10), returning 15.
  export public caller : Unit -> Int =
    lambda _.
      let base = 100 in
      add_base 5;
}
