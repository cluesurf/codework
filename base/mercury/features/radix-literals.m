:- module radix_literals.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

main(!IO) :-
    Binary = 0b101010,
    Octal = 0o52,
    Hexadecimal = 0x2A,
    ( if Binary = Octal, Octal = Hexadecimal, Hexadecimal = 42 then
        io.format("all equal: %d %d %d\n",
            [i(Binary), i(Octal), i(Hexadecimal)], !IO)
    else
        io.write_string("mismatch\n", !IO)
    ).
