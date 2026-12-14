unit Tuples {
  export public middle : (Int, Int, Int) -> Int =
    lambda triple.
      match triple {
        (_, y, _) => y
      };

  export public picked : Int = middle (10, 20, 30);
}
