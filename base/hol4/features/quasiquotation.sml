open HolKernel boolLib bossLib arithmeticTheory;

val scale = 3;
val scale_tm = numSyntax.term_of_int scale;

(* Antiquotation `^scale_tm` splices an evaluated ML term into a quoted HOL AST. *)
val scaled_expr = ``^scale_tm * (x : num)``;
val instantiated = subst [``x : num`` |-> ``5n``] scaled_expr;
val evaluated = EVAL instantiated;
