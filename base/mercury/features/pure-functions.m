:- module pure_functions.
:- interface.
:- import_module io.

:- func square_sum(int, int) = int.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

% Pure by default: no io state is threaded, so console I/O or impure calls
% inside square_sum/2 are rejected statically at compile time.
square_sum(A, B) = A * A + B * B.

main(!IO) :-
    io.format("square_sum(3, 4) = %d\n", [i(square_sum(3, 4))], !IO).
