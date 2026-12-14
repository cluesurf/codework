open HolKernel boolLib bossLib arithmeticTheory listTheory;

val is_sorted_def = Define `
  (is_sorted ([]:num list) = T) /\
  (is_sorted [x] = T) /\
  (is_sorted (x::y::rest) = (x <= y /\ is_sorted (y::rest)))
`;

val insert_sorted_def = Define `
  (insert_sorted (x:num) [] = [x]) /\
  (insert_sorted x (head::tail) =
    if x <= head then x::head::tail else head::insert_sorted x tail)
`;

val insert_preserves_sorted = prove (
  `!xs x. is_sorted xs ==> is_sorted (insert_sorted x xs)`,
  Induct_on `xs` >> rw [is_sorted_def, insert_sorted_def] >>
  Cases_on `xs` >> fs [is_sorted_def, insert_sorted_def] >>
  rw [is_sorted_def]
);

val insert_membership = prove (
  `!xs x y. MEM y (insert_sorted x xs) <=> (y = x \/ MEM y xs)`,
  Induct_on `xs` >> rw [insert_sorted_def] >> metis_tac []
);
