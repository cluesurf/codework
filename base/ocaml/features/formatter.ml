(* Format deterministically into canonical project style with:
   [ocamlformat --inplace formatter.ml] or [dune fmt] *)
let greet name =
  let trimmed = String.trim name in
  Printf.sprintf "Hello, %s!" trimmed

let () =
  assert (greet " Ada " = "Hello, Ada!");
  print_endline (greet " Ada ")
