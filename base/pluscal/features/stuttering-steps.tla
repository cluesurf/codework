---- MODULE StutteringCounter ----
EXTENDS Integers
(* --algorithm Stutter {
  variable count = 0;
  {
    Tick: while (count < 3) {
      either { count := count + 1; }
      or     { skip; }
    }
  }
} *)
\* Translated TLA+ spec: Init /\ [][Next]_<<count>>
====
