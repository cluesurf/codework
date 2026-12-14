---- MODULE test ----
EXTENDS code

SafetyInvariant ==
    /\ TypeOK
    /\ MutualExclusion

THEOREM Spec => []SafetyInvariant
====
