(* Uses ppxlib.metaquot to quote OCaml syntax with unquoted AST holes. *)
open Ppxlib

let build_scaled_expr scale =
  let loc = Location.none in
  let scale_ast = Ast_builder.Default.eint ~loc scale in
  [%expr [%e scale_ast] * x]

let () =
  let expr = build_scaled_expr 3 in
  let rendered = Pprintast.string_of_expression expr in
  assert (rendered = "3 * x");
  let evaluate x = 3 * x in
  assert (evaluate 5 = 15);
  Printf.printf "%s -> %d\n" rendered (evaluate 5)
