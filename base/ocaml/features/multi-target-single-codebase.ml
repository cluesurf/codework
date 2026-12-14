(* Compile this single shared module to both native and JavaScript with Dune:
     (executable (name main) (modes native js)) *)
let greet name = "Hello, " ^ name ^ "!"

let () =
  assert (greet "Ada" = "Hello, Ada!");
  print_endline (greet "Ada")
