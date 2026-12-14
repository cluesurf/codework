(* Transpile typed OCaml into readable JavaScript modules with Melange:
     (melange.emit (target output) (modules main))
   Then execute the emitted JS module with Node. *)
let greet (name : string) : string = "Hello, " ^ name ^ "!"

let () =
  assert (greet "Ada" = "Hello, Ada!");
  print_endline (greet "Ada")
