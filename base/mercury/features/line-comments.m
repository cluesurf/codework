:- module line_comments.
:- interface.
:- import_module io.

:- func double_value(int) = int.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

% Compute twice the supplied integer argument.
double_value(Number) =
    Number * 2. % Multiply input by 2

main(!IO) :-
    io.format("double_value(6) = %d\n", [i(double_value(6))], !IO),
    io.format("double_value(-3) = %d\n", [i(double_value(-3))], !IO).
