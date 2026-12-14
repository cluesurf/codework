unit Comments {
  -- Returns twice the supplied integer value.
  export public double_value : Int -> Int =
    lambda n.
      @mul 2 n; -- multiply n by 2
}
