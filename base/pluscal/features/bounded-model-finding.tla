---- MODULE BoundedGraphCycle ----
EXTENDS FiniteSets
CONSTANT Nodes
(* --algorithm GraphCheck {
  variables next = [n \in Nodes |-> n], hasCycle = FALSE;
  {
    Check: hasCycle := \E n \in Nodes : next[n] = n;
  }
} *)
AcyclicInvariant == ~hasCycle
====
