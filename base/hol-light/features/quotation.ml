(* Backtick quotations build unevaluated kernel term ASTs without reducing them. *)
let form = `1 + 2`;;

let operator, operands = strip_comb form;;
let operator_name, _ = dest_const operator;;
let form_elements = operator :: operands;;

let () =
  assert (operator_name = "+");
  assert (List.length form_elements = 3);;
