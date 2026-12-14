---- MODULE Ranges ----
EXTENDS Integers

RECURSIVE SumSet(_)
SumSet(S) ==
    IF S = {} THEN 0
    ELSE LET x == CHOOSE v \in S : TRUE
         IN x + SumSet(S \ {x})

SteppedRange == {n \in 2..10 : n % 2 = 0}
Total == SumSet(SteppedRange)
====
