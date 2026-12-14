open HolKernel boolLib bossLib arithmeticTheory;

(* Double-backtick quotation constructs an unevaluated HOL term AST. *)
val form = ``1n + 2``;
val (operator, operands) = strip_comb form;
val head_symbol = fst (dest_const operator);
val element_count = 1 + length operands;

val checked = (head_symbol = "+") andalso (element_count = 3);
