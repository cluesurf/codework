---- MODULE WeakFairnessCounter ----
EXTENDS Integers
(* --fair algorithm Counter {
  variable x = 0;
  {
    Inc: while (x < 3) {
      x := x + 1;
    }
  }
} *)
EventuallyThree == <>(x = 3)
====
