:- module array_literals.
:- interface.
:- import_module io.

:- func inspect_primes = {int, int, int}.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module array, int, list, string.

inspect_primes = {Size, First, Last} :-
    Primes = array([2, 3, 5, 7, 11]),
    Size = array.size(Primes),
    First = Primes ^ elem(0),
    Last = Primes ^ elem(Size - 1).

main(!IO) :-
    {Size, First, Last} = inspect_primes,
    io.format("(%d, %d, %d)\n", [i(Size), i(First), i(Last)], !IO).
