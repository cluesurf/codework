edge(1, 2).
edge(2, 3).
edge(3, 4).

path(X, Y) :- edge(X, Y).
path(X, Z) :- path(X, Y), edge(Y, Z).

# Bottom-up evaluation iterates to the least fixed point: (1,2), (1,3), (1,4).
reachable_from_one(Target) :- path(1, Target).
