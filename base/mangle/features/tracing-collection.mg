# Reachability from active roots distinguishes live chains from orphan cycles.
root_ref(/head).
ref(/head, /middle).
ref(/middle, /tail).
ref(/orphan_a, /orphan_b).
ref(/orphan_b, /orphan_a).

live(Node) :- root_ref(Node).
live(Next) :- live(Node), ref(Node, Next).

reclaimable(Node) :- ref(Node, _), !live(Node).
