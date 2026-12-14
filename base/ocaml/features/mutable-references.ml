let add_five cell =
  cell := !cell + 5

let () =
  let total = ref 10 in
  add_five total;
  Printf.printf "%d\n" !total
