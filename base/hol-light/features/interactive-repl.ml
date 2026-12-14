(* Feed prompts directly into the HOL Light / OCaml interactive toplevel (`hol.sh`):
     # let x = 21;;
     val x : int = 21
     # x * 2;;
     val it : int = 42 *)
let x = 21;;
let result = x * 2;;

let () =
  assert (result = 42);
  Printf.printf "%d\n" result;;
