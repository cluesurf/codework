byte x = 0;

ltl reachesThree { <> (x == 3) }

// Verified under Spin weak fairness (-f) so Inc cannot starve forever
active proctype Inc() {
  do
  :: x < 3 -> x++
  od
}

active proctype Stutter() {
  do :: skip od
}
