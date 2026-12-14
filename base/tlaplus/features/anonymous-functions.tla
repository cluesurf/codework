---- MODULE AnonymousFunctions ----
EXTENDS Integers

MakeAdder(step) == [x \in 0..100 |-> x + step]

AddFive == MakeAdder(5)
Result == AddFive[7]
====
