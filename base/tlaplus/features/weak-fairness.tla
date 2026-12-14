---- MODULE WeakFairness ----
EXTENDS Naturals
VARIABLE x

Init == x = 0
Inc == x < 3 /\ x' = x + 1

Spec == Init /\ [][Inc]_x /\ WF_x(Inc)
ReachesThree == <>(x = 3)
====
