unit Currying {
  export public multiply : Int -> Int -> Int =
    lambda a. lambda b. @mul a b;

  export public double : Int -> Int =
    multiply 2;

  export public result : Int =
    double 9;
}
