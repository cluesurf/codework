open HolKernel boolLib bossLib arithmeticTheory;

val add_zero = prove (
  ``!n : num. n + 0 = n``,
  Induct_on `n` >>
  rw [ADD_CLAUSES]
);

val specialized = SPEC ``42n`` add_zero;
