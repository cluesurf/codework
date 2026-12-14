unit Pipeline {
  private add_one : Int -> Int = lambda x. @add x 1;
  private square : Int -> Int = lambda x. @mul x x;

  private apply_all : List (Int -> Int) -> Int -> Int =
    lambda ops. lambda acc.
      match ops {
        [] => acc,
        [fn | rest] => apply_all rest (fn acc)
      };

  export public result : Int =
    apply_all [add_one, square] 3;
}
