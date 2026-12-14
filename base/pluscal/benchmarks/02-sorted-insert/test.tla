---- MODULE test ----
EXTENDS code

InputAlwaysSorted ==
    IsSorted(input)

SafetyInvariant ==
    /\ InputAlwaysSorted
    /\ SortedInsertInvariant

THEOREM Spec => []SafetyInvariant
====
