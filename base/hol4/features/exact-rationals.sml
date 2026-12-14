open HolKernel boolLib bossLib ratTheory ratLib;

val sum_thm = prove (
  ``(1 / 3 : rat) + (1 / 6) = 1 / 2``,
  RAT_CALC_TAC
);

val product_thm = prove (
  ``(2 / 3 : rat) * (9 / 4) = 3 / 2``,
  RAT_CALC_TAC
);
