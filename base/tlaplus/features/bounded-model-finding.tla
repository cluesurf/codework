---- MODULE BoundedModelFinding ----
EXTENDS Naturals
Nodes == 1..4
VARIABLE next

Init == next \in [Nodes -> SUBSET Nodes]
Next == UNCHANGED next

Step(S) == S \cup UNION {next[u] : u \in S}
Reach(n) == Step(Step(Step(next[n])))
Acyclic == \A n \in Nodes : n \notin Reach(n)
====
