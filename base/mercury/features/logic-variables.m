:- module logic_variables.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list.

main(!IO) :-
    ( if list.append([1, 2], Target, [1, 2, 3, 4]) then
        io.write_line(Target, !IO)
    else
        io.write_string("no solution\n", !IO)
    ).
