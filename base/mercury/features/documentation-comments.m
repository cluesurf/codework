:- module documentation_comments.
:- interface.
:- import_module io.

% double(Number) = Result:
%
% Return twice the given integer value.
% Parameter Number: the integer input to double.
% Returns: the product Number * 2.
:- func double(int) = int.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

double(Number) = Number * 2.

main(!IO) :-
    io.format("double(6) = %d\n", [i(double(6))], !IO).
