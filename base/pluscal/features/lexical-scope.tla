---- MODULE LexicalScope ----
EXTENDS Integers
Base == 10
AddBase(x) == x + Base

(* --algorithm Caller {
  variable result = 0;
  {
    Run: with (base = 100) {
      result := AddBase(5);
    }
  }
} *)
====
