(* Feed into the standard [ocaml] or [utop] REPL:
     # let x = 21;;
     val x : int = 21
     # x * 2;;
     - : int = 42 *)
let x = 21;;
let result = x * 2;;

let () =
  assert (result = 42);
  Printf.printf "%d\n" result
;;
