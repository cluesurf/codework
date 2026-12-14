let add_one x = x + 1
let square x = x * x

let apply_all functions initial =
  List.fold_left (fun value fn -> fn value) initial functions

let () =
  let pipeline = [ add_one; square ] in
  let result = apply_all pipeline 3 in
  assert (result = 16);
  Printf.printf "%d\n" result
