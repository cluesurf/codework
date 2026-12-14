(* as-patterns bind the entire matched tuple while unpacking its components. *)
let inspect = function
  | (x, y) as whole -> (x + y, whole);;

let () =
  assert (inspect (3, 7) = (10, (3, 7)));
  assert (inspect (0, 5) = (5, (0, 5)));
  let total, (a, b) = inspect (3, 7) in
  Printf.printf "(%d, (%d, %d))\n" total a b;;
