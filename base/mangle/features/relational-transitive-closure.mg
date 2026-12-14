next(/a, /b).
next(/b, /c).
next(/c, /d).

reach(X, Y) :- next(X, Y).
reach(X, Z) :- reach(X, Y), next(Y, Z).

from_a(Target) :- reach(/a, Target).
has_cycle(Node) :- reach(Node, Node).
