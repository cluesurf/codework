module GreetTranspile

// Transpile verified F* into readable OCaml source (`GreetTranspile.ml`):
// fstar.exe --codegen OCaml GreetTranspile.fst
let greet (name : string) : Tot string =
  "Hello, " ^ name ^ "!"

let greeting : string = greet "Ada"

let verify_greeting () : Lemma (greeting == "Hello, Ada!") = ()
