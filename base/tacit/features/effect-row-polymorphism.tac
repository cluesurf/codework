unit RowPoly {
  -- Polymorphic over effect row `e`: pure callbacks stay pure, Log callbacks propagate Log.
  export public apply_twice : forall e. (Int -> Int ! e) -> Int -> Int ! e =
    lambda fn. lambda x. fn (fn x);

  private inc : Int -> Int = lambda n. @add n 1;

  private log_inc : Int -> Int ! Log =
    lambda n.
      let _ = @log (@int_to_text n) in
      @add n 1;

  export public pure_out : Int = apply_twice inc 4;
  export public logged_out : Unit -> Int ! Log = lambda _. apply_twice log_inc 4;
}
