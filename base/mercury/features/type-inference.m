:- module type_inference.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

main(!IO) :-
    Numbers = [1, 2, 3],
    Doubled = list.map((func(Number) = Number * 2), Numbers),
    Sum = list.foldl((func(Number, Total) = Number + Total), Doubled, 0),
    io.format("sum = %d\n", [i(Sum)], !IO).
