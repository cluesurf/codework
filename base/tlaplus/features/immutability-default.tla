---- MODULE ImmutabilityDefault ----
EXTENDS Integers

Base == 10
Next == Base + 5

VARIABLE counter

Init == counter = 0
Step == counter < 2 /\ counter' = counter + 1
====
