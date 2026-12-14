:- module single_assignment_variables.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

:- pred check_answer(int::in, int::in) is semidet.
check_answer(Answer, Expected) :-
    Answer = Expected.

main(!IO) :-
    Answer = 42,
    ( if check_answer(Answer, 42) then
        io.format("matched consistent binding: %d\n", [i(Answer)], !IO)
    else
        io.write_string("unexpected mismatch\n", !IO)
    ),
    ( if check_answer(Answer, 99) then
        io.write_string("unexpected rebind\n", !IO)
    else
        io.write_string("conflicting binding 99 rejected\n", !IO)
    ).
