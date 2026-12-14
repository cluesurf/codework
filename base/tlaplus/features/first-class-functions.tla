---- MODULE FirstClassFunctions ----
EXTENDS Integers, Sequences

AddOne == [x \in 0..20 |-> x + 1]
Square == [x \in 0..20 |-> x * x]

Ops == <<AddOne, Square>>
Result == Ops[2][Ops[1][3]]
====
