def make_adder (step: i64) : (i64 -> i64) =
  \x -> x + step

entry main : (i64, i64) =
  let add_five = make_adder 5
  in (add_five 7, make_adder 10 3)
