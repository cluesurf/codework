---- MODULE StructuralEquality ----
EXTENDS Integers, Sequences
(* --algorithm CompareNodes {
  variables
    left  = [tag |-> "a", items |-> <<1, 2>>],
    right = [tag |-> "a", items |-> <<1, 2>>],
    same  = FALSE;
  {
    Check: same := (left = right);
  }
} *)
====
