let parity_label n =
  match abs n mod 2 with
  | 0 -> "even"
  | 1 -> "odd"
  | _ -> assert false

let () =
  assert (parity_label 4 = "even");
  assert (parity_label 7 = "odd");
  Printf.printf "%s, %s\n" (parity_label 4) (parity_label 7)
