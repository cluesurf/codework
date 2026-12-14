(* Requires ppx_deriving (dune: (preprocess (pps ppx_deriving.eq ppx_deriving.show))). *)
type user = { name : string } [@@deriving eq, show]

let () =
  let first = { name = "Ada" } in
  let second = { name = "Ada" } in
  assert (equal_user first second);
  print_endline (show_user first)
