:- module structural_equality.
:- interface.
:- import_module io, list.

:- type tree_node
    --->    node(string, list(int)).

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module bool.

main(!IO) :-
    First = node("a", [1, 2]),
    Second = node("a", [1, 2]),
    Third = node("a", [1, 3]),
    EqualSame = ( if First = Second then yes else no ),
    EqualDifferent = ( if First = Third then yes else no ),
    io.write_line({EqualSame, EqualDifferent}, !IO).
