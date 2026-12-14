(* OCaml derives infix precedence from the operator's leading character:
   operators starting with '*' bind tighter than '+'. *)
let ( *++ ) a b = (a * b) + 1

let () =
  let left = 1 + 2 *++ 3 in
  let right = 2 *++ 3 + 1 in
  assert (left = 8);
  assert (right = 8);
  Printf.printf "%d, %d\n" left right
