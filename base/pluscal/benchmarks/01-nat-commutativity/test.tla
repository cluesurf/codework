---- MODULE test ----
EXTENDS code

TypeOK ==
    /\ a \in 0..6
    /\ b \in 0..6
    /\ rem \in 0..6
    /\ sumAB \in 0..12
    /\ sumBA \in 0..12
    /\ sumZero \in 0..6
    /\ done \in BOOLEAN

SafetyInvariant ==
    /\ TypeOK
    /\ CommutativityInvariant

THEOREM Spec => []SafetyInvariant
====
