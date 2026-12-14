(* Build a fully statically linked executable on musl Linux:
   [ocamlopt -ccopt -static single-static-binary-distribution.ml -o hello]
   Verify zero shared libraries with [ldd ./hello] and run [./hello]. *)
let () = print_endline "Hello, Ada!"
