(* Compile to a standalone native binary:
   ocamlopt -O2 native-compilation.ml -o hello && ./hello *)
let () =
  print_endline "Hello, Ada!"
