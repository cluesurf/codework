:- table reach/2.

edge(a, b).
edge(b, a).
edge(b, c).

reach(X, Y) :- edge(X, Y).
reach(X, Y) :- reach(X, Z), edge(Z, Y).

main :-
    findall(Node, reach(a, Node), RawNodes),
    sort(RawNodes, Reachable),
    Reachable == [a, b, c],
    writeln(Reachable).
