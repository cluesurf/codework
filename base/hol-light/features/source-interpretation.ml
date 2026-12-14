(* Execute directly with the OCaml / HOL Light interpreter with zero build artifacts:
     ocaml source-interpretation.ml *)
let greeting = "Hello, Ada!";;

let () =
  assert (greeting = "Hello, Ada!");
  print_endline greeting;;
