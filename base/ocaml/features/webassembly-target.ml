(* Compile to WebAssembly with wasm_of_ocaml (dune: (executable (name main) (modes wasm))). *)
open Js_of_ocaml

let () =
  Js.export "add" (fun a b -> a + b)
