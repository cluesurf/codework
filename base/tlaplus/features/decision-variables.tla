---- MODULE DecisionVariables ----
EXTENDS Integers
VARIABLES x, y

Init ==
    /\ x \in 1..5
    /\ y \in 1..5
    /\ x + y = 7
    /\ x < y

Next == UNCHANGED <<x, y>>
====
