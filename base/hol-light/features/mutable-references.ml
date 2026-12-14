(* ref allocates a mutable cell updated with := and read with !. *)
let add_five cell =
  cell := !cell + 5;;

let () =
  let total = ref 10 in
  add_five total;
  assert (!total = 15);
  Printf.printf "%d\n" !total;;
