:- module proper_tail_recursion.
:- interface.
:- import_module io.

:- func sum_to(int64, int64) = int64.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int64, list, string.

:- pragma require_tail_recursion(sum_to/2).
sum_to(Limit, Accumulator) =
    ( if Limit =< 0i64 then
        Accumulator
    else
        sum_to(Limit - 1i64, Accumulator + Limit)
    ).

main(!IO) :-
    Total = sum_to(100000i64, 0i64),
    io.format("sum_to(100000) = %d\n", [i64(Total)], !IO).
