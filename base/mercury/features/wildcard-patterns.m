:- module wildcard_patterns.
:- interface.
:- import_module io.

:- func middle({A, B, C}) = B.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

middle({_, Second, _}) = Second.

main(!IO) :-
    Number = middle({1, 42, 9}),
    Letter = middle({"a", "b", "c"}),
    io.format("number=%d letter=%s\n", [i(Number), s(Letter)], !IO).
