:- module higher_order_functions.
:- interface.
:- import_module io.

:- func apply_twice(func(int) = int, int) = int.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

apply_twice(Transform, Value) = Transform(Transform(Value)).

main(!IO) :-
    Added = apply_twice((func(X) = X + 3), 4),
    Doubled = apply_twice((func(X) = X * 2), 3),
    io.format("added=%d doubled=%d\n", [i(Added), i(Doubled)], !IO).
