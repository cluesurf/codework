let make_adder offset = fun value -> value + offset

let () =
  let add_seven = make_adder 7 in
  let add_ten = make_adder 10 in
  assert (add_seven 5 = 12);
  assert (add_ten 5 = 15);
  Printf.printf "%d, %d\n" (add_seven 5) (add_ten 5)
