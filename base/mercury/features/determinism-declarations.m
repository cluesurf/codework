:- module determinism_declarations.
:- interface.
:- import_module io.

:- pred double_value(int::in, int::out) is det.
:- pred parse_positive(int::in, int::out) is semidet.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

double_value(Number, Number * 2).

% Declaring parse_positive as det is rejected by Mercury's determinism checker
% because the test Number > 0 can fail.
parse_positive(Number, Number) :-
    Number > 0.

main(!IO) :-
    double_value(6, Doubled),
    io.format("double_value(6) = %d\n", [i(Doubled)], !IO),
    ( if parse_positive(-1, Positive) then
        io.format("positive = %d\n", [i(Positive)], !IO)
    else
        io.write_string("parse_positive(-1) failed cleanly\n", !IO)
    ).
