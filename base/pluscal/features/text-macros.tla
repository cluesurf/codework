---- MODULE MaxMacro ----
EXTENDS Integers
(* --algorithm MaxMacro {
  variables first = 0, second = 0;
  macro MaxValue(out, a, b) {
    out := IF (a) > (b) THEN (a) ELSE (b);
  }
  {
    Eval1: MaxValue(first, 10, 25);
    Eval2: MaxValue(second, 3 + 4, 6);
  }
} *)
====
