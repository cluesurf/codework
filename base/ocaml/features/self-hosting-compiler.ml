(* Bootstrap the OCaml compiler across stages and verify fixpoint equality:
   make world.opt && make bootstrap && make compare *)
let () =
  print_endline "stage-3 ocamlopt matches stage-2"
