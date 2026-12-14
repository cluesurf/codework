(* Functions are first-class values stored in ordinary lists and folded cleanly. *)
let add_one x = x + 1;;
let square x = x * x;;

let apply_all operations initial =
  List.fold_left (fun acc fn -> fn acc) initial operations;;

let () =
  let result = apply_all [add_one; square] 3 in
  assert (result = 16);
  Printf.printf "%d\n" result;;
