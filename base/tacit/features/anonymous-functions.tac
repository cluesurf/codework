unit Closures {
  export public make_adder : Int -> (Int -> Int) =
    lambda step. lambda value. @add value step;

  export public add_five : Int -> Int =
    make_adder 5;

  export public total : Int =
    add_five 7;
}
