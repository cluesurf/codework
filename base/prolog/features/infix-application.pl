:- op(700, xfx, divides).

Divisor divides Dividend :-
    Divisor =\= 0,
    0 =:= Dividend mod Divisor.

main :-
    (3 divides 12 -> First = true ; First = false),
    (5 divides 12 -> Second = true ; Second = false),
    First == true,
    Second == false,
    format('3 divides 12 -> ~w, 5 divides 12 -> ~w~n', [First, Second]).
