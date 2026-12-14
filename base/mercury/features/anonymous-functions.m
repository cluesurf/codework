:- module anonymous_functions.
:- interface.
:- import_module io.

:- func make_adder(int) = (func(int) = int).
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

make_adder(Step) = (func(Value) = Value + Step).

main(!IO) :-
    AddFive = make_adder(5),
    AddTen = make_adder(10),
    io.format("add_five(7) = %d\n", [i(AddFive(7))], !IO),
    io.format("add_ten(3) = %d\n", [i(AddTen(3))], !IO).
