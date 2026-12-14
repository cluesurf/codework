:- module mode_declarations.
:- interface.
:- import_module io.

:- pred add_pair(int, int, int).
:- mode add_pair(in, in, out) is det.
:- mode add_pair(in, out, in) is det.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

add_pair(X, Y, Sum) :-
    Sum = X + Y.

main(!IO) :-
    add_pair(4, 6, ForwardSum),
    add_pair(4, SolvedY, 10),
    io.format("sum=%d y=%d\n", [i(ForwardSum), i(SolvedY)], !IO).
