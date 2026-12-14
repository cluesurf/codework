open HolKernel boolLib bossLib;

val _ = Datatype `unary = Zero | Succ unary`;

val add_unary_def = Define `
  (add_unary Zero b = b) /\
  (add_unary (Succ a) b = Succ (add_unary a b))
`;

val add_zero_left = prove (
  `!a. add_unary Zero a = a`,
  rw [add_unary_def]
);

val add_zero_right = prove (
  `!a. add_unary a Zero = a`,
  Induct_on `a` >> rw [add_unary_def]
);

val add_succ_right = prove (
  `!a b. add_unary a (Succ b) = Succ (add_unary a b)`,
  Induct_on `a` >> rw [add_unary_def]
);

val add_commutativity = prove (
  `!a b. add_unary a b = add_unary b a`,
  Induct_on `a` >> rw [add_unary_def, add_zero_right, add_succ_right]
);
