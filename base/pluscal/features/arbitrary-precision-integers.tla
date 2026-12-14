---- MODULE BigIntegers ----
EXTENDS Integers
RECURSIVE Fact(_)
Fact(n) == IF n = 0 THEN 1 ELSE n * Fact(n - 1)

(* --algorithm BigMath {
  variables pow100 = 0, fact30 = 0;
  {
    Compute:
      pow100 := 2^100;
      fact30 := Fact(30);
  }
} *)
====
