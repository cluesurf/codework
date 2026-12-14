unit Logic {
  export public safe_divides : Int -> Int -> Bool =
    lambda divisor. lambda dividend.
      @neq divisor 0 && @eq (@mod dividend divisor) 0;

  export public run_checks : Unit -> (Bool, Bool, Int) ! Mut =
    lambda _.
      let probe_count = @ref 0 in
      let probe_side_effect : Unit -> Bool ! Mut =
        lambda _.
          let _ = @set probe_count (@add (@get probe_count) 1) in
          true in
      let div_ok = safe_divides 0 10 in
      let or_ok = true || probe_side_effect () in
      (div_ok, or_ok, @get probe_count);
}
