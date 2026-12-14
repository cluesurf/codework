:- module unification.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

:- type inner_node
    --->    node(int, int).

:- type outer_pair
    --->    pair(int, inner_node).

main(!IO) :-
    pair(X, node(3, Y)) = pair(10, node(Z, 20)),
    io.format("X=%d Y=%d Z=%d\n", [i(X), i(Y), i(Z)], !IO),
    ( if {1, 2} = {1, 3} then
        io.write_string("unexpected match\n", !IO)
    else
        io.write_string("pair(1, 2) = pair(1, 3) failed\n", !IO)
    ).
