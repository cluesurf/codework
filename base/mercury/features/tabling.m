:- module tabling.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module solutions.

:- type node
    --->    a
    ;       b
    ;       c.

:- pred edge(node::in, node::out) is nondet.
edge(a, b).
edge(b, a).
edge(b, c).

% Minimal-model tabling terminates left-recursive cyclic queries (compile with .mm grade).
:- pragma minimal_model(reach/2).
:- pred reach(node::in, node::out) is nondet.
reach(Source, Target) :-
    edge(Source, Target).
reach(Source, Target) :-
    reach(Source, Middle),
    edge(Middle, Target).

main(!IO) :-
    solutions(reach(a), Reachable),
    io.write_line(Reachable, !IO).
