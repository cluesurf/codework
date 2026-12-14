let make_adder step = fun value -> value + step

let result =
  let add_five = make_adder 5 in
  add_five 7
