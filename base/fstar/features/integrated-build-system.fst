module GreetCli

open FStar.All
open FStar.IO

// Standard F* build workflow using built-in dependency scanning (`--dep full`)
// paired with a Makefile or dune manifest to emit the `greet-cli` executable:
//   fstar.exe --dep full GreetCli.fst > .depend
//   fstar.exe --codegen OCaml GreetCli.fst
//   ocamlfind opt -linkpkg -package fstar.lib GreetCli.ml -o greet-cli
let greet (name : string) : Tot string =
  "Hello, " ^ name ^ "!"

let main () : ML unit =
  print_string (greet "Ada" ^ "\n")

let _ = main ()
