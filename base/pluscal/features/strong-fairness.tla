---- MODULE StrongFairnessLock ----
EXTENDS Integers
(* --algorithm TwoProcLock {
  variable state = "idle";
  fair+ process (Worker \in {1, 2}) {
    Enter: state := "in_cs";
    Leave: state := "idle";
  }
} *)
Liveness == <>(state = "in_cs")
====
