unit Bindings {
  export public base : Int = 10;
  export public next : Int = @add base 5;

  -- Plain bindings are immutable; explicit mutation requires the Mut effect.
  export public count_to_two : Unit -> Int ! Mut =
    lambda _.
      let counter = @ref 0 in
      let _ = @set counter (@add (@get counter) 1) in
      let _ = @set counter (@add (@get counter) 1) in
      @get counter;
}
