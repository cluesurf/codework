module Hello

open FStar.All
open FStar.IO

// Compile to a standalone native executable via OCaml extraction:
// fstar.exe --codegen OCaml Hello.fst && ocamlfind opt -linkpkg -package fstar.lib Hello.ml -o hello
let main () : ML unit =
  print_string "Hello, Ada!\n"

let _ = main ()
