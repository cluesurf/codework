---- MODULE StutteringSteps ----
EXTENDS Naturals
VARIABLE count

Init == count = 0
Next == count' = count + 1

\* [][Next]_<<count>> permits Next or stuttering (count' = count).
Spec == Init /\ [][Next]_<<count>>
====
