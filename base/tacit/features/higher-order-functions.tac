unit HigherOrder {
  export public apply_twice : (Int -> Int) -> Int -> Int =
    lambda fn. lambda value. fn (fn value);

  export public result : Int =
    apply_twice (lambda x. @add x 3) 4;
}
