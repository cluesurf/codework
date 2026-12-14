:- module static_typing.
:- interface.
:- import_module io.

:- func line_total(int, int) = int.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

line_total(UnitPrice, Quantity) = UnitPrice * Quantity.

main(!IO) :-
    Total = line_total(15, 3),
    % Passing a string such as line_total("15", 3) fails static type checking.
    io.format("line_total(15, 3) = %d\n", [i(Total)], !IO).
