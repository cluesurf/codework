:- module currying.
:- interface.
:- import_module io.

:- func multiply(int) = (func(int) = int).
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

multiply(Factor) = (func(Value) = Factor * Value).

main(!IO) :-
    Double = multiply(2),
    io.format("double(9) = %d\n", [i(Double(9))], !IO).
