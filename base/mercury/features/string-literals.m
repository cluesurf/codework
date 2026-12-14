:- module string_literals.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

main(!IO) :-
    Greeting = "Hello, \"world\"\n",
    Length = string.count_code_points(Greeting),
    io.write_string(Greeting, !IO),
    io.format("length = %d\n", [i(Length)], !IO).
