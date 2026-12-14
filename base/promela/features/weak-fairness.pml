byte x = 0;

active proctype Counter() {
  do
  :: x < 3 -> progress: x++
  :: x == 3 -> break
  od;
}

// Verify liveness under weak fairness: spin -a -f weak-fairness.pml
ltl reaches_three { <> (x == 3) }
