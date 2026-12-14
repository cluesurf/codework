unit Inference {
  private fold_doubled : List Int -> Int -> Int =
    lambda items. lambda acc.
      match items {
        [] => acc,
        [head | tail] =>
          let doubled = @mul head 2 in
          fold_doubled tail (@add acc doubled)
      };

  export public sum_doubled : Int =
    let numbers = [1, 2, 3] in
    let start = 0 in
    fold_doubled numbers start;
}
