type list_metric = { run : 'a. 'a list -> int }

let apply_to_both transform numbers words =
  (transform.run numbers, transform.run words)

(* Passing a monomorphic [int list -> int] function fails at compile time. *)
let () =
  let length_metric = { run = List.length } in
  let counts = apply_to_both length_metric [ 1; 2; 3 ] [ "a"; "b" ] in
  assert (counts = (3, 2));
  Printf.printf "(%d, %d)\n" (fst counts) (snd counts)
