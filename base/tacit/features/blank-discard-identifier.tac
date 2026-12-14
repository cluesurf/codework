unit Pairs {
  export public second_value : (Int, Int) -> Int =
    lambda pair.
      match pair {
        (_, second) => second
      };

  export public picked : Int = second_value (10, 42);
}
