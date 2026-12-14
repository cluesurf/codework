(* Workaround: compile OCaml / HOL Light source into a native executable with ocamlopt:
     ocamlopt -o hello native-compilation.ml && ./hello *)
let greeting = "Hello, Ada!";;

let () =
  assert (greeting = "Hello, Ada!");
  print_endline greeting;;
