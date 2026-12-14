:- table path/2.

edge(1, 2).
edge(2, 3).
edge(3, 4).
edge(4, 2).

path(X, Y) :- edge(X, Y).
path(X, Z) :- path(X, Y), edge(Y, Z).

main :-
    findall(Target, path(1, Target), RawTargets),
    sort(RawTargets, Targets),
    Targets == [2, 3, 4],
    writeln(Targets).
