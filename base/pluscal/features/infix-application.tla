---- MODULE InfixDivides ----
EXTENDS Integers
a | b == (b % a) = 0

(* --algorithm CheckDivides {
  variable ok = FALSE;
  {
    Run: ok := 3 | 12;
  }
} *)
====
