open HolKernel boolLib bossLib integerTheory;

(* Leaving a free variable `hole` inside a HOL4 term lets the type checker
   infer its exact required type from surrounding bindings `f` and `x`. *)
val apply_twice_skeleton = ``\(f : int -> int) (x : int). f hole : int``;
val hole_var = hd (free_vars apply_twice_skeleton);
val expected_hole_type = type_of hole_var;

val apply_twice_def = Define `
  apply_twice (f : int -> int) (x : int) : int = f (f x)
`;

val check_twice = prove (
  ``apply_twice (\n. n + 3) 4 = 10``,
  EVAL_TAC
);
