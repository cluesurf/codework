---- MODULE test ----
EXTENDS code

Bound == 0..8

VARIABLES curA, curB

Init ==
    /\ curA \in Bound
    /\ curB \in Bound

Next ==
    /\ curA' \in Bound
    /\ curB' \in Bound

Spec ==
    Init /\ [][Next]_<<curA, curB>>

ArithmeticInvariant ==
    /\ RightIdentity(curA)
    /\ RightIdentity(curB)
    /\ Commutative(curA, curB)

ASSUME \A a \in Bound : RightIdentity(a)
ASSUME \A a, b \in Bound : Commutative(a, b)

THEOREM Spec => []ArithmeticInvariant
====
