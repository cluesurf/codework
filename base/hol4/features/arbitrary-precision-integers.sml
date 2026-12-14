open HolKernel boolLib bossLib arithmeticTheory;

val power_thm = EVAL ``2n ** 100``;
val fact_thm = EVAL ``FACT 30``;

fun factorial (n : int) : IntInf.int =
  if n <= 1 then IntInf.fromInt 1
  else IntInf.* (IntInf.fromInt n, factorial (n - 1))

val twoPow100 : IntInf.int = IntInf.pow (IntInf.fromInt 2, 100)
val fact30 : IntInf.int = factorial 30
