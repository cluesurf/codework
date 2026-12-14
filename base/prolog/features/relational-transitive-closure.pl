:- table reach/3.

edge(acyclic, a, b).
edge(acyclic, b, c).
edge(acyclic, c, d).

edge(cyclic, X, Y) :- edge(acyclic, X, Y).
edge(cyclic, d, a).

reach(Graph, X, Y) :- edge(Graph, X, Y).
reach(Graph, X, Z) :- reach(Graph, X, Y), edge(Graph, Y, Z).

is_acyclic(Graph) :-
    \+ reach(Graph, Node, Node).

main :-
    findall(Node, reach(acyclic, a, Node), RawNodes),
    sort(RawNodes, Reachable),
    Reachable == [b, c, d],
    is_acyclic(acyclic),
    \+ is_acyclic(cyclic),
    format('reachable=~w acyclic=true cyclic_rejected=true~n', [Reachable]).
