unit PureMath {
  -- Empty effect row guarantees referential transparency; IO or Mut is rejected.
  export public square_sum : Int -> Int -> Int =
    lambda a. lambda b.
      @add (@mul a a) (@mul b b);

  export public result : Int = square_sum 3 4;
}
