[@@@warning "@8"]

(* Irrefutable tuple destructuring compiles cleanly, whereas writing
   [let Some v = opt] fails under Warning 8 (non-exhaustive pattern match). *)
let unpack_pair pair =
  let x, y = pair in
  (x, y)

let () =
  let x, y = unpack_pair (2, 5) in
  assert (x = 2 && y = 5);
  Printf.printf "(%d, %d)\n" x y
