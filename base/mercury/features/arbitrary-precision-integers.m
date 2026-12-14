:- module arbitrary_precision_integers.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, integer, list, string.

:- func factorial(int) = integer.
factorial(N) =
    ( if N =< 1 then
        integer.one
    else
        integer(N) * factorial(N - 1)
    ).

main(!IO) :-
    Power = integer.pow(integer(2), integer(100)),
    Fact30 = factorial(30),
    io.format("2^100 = %s\n", [s(integer.to_string(Power))], !IO),
    io.format("30!   = %s\n", [s(integer.to_string(Fact30))], !IO).
