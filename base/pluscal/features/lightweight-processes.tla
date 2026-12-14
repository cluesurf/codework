---- MODULE ParallelWorkers ----
EXTENDS Integers
(* --algorithm Workers {
  variable inbox = [w \in {1, 2} |-> 0], total = 0;
  process (Worker \in {1, 2}) {
    Compute: inbox[self] := IF self = 1 THEN 6 * 7 ELSE 3 * 5;
  }
  process (Parent = 0) {
    Wait: await inbox[1] > 0 /\ inbox[2] > 0;
    Sum:  total := inbox[1] + inbox[2];
  }
} *)
====
