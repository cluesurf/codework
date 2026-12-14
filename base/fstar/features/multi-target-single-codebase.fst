module Greet

// Compile this single F* source to multiple targets:
// fstar.exe --codegen OCaml Greet.fst
// fstar.exe --codegen FSharp Greet.fst
let greet (name : string) : Tot string =
  "Hello, " ^ name ^ "!"

let verify_greet () : Lemma (greet "Ada" == "Hello, Ada!") = ()
