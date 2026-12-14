:- module blank_discard_identifier.
:- interface.
:- import_module io.

:- func second_value({A, B}) = B.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

second_value({_, Value}) = Value.

main(!IO) :-
    Number = second_value({10, 42}),
    Word = second_value({"skip", "keep"}),
    io.format("number=%d word=%s\n", [i(Number), s(Word)], !IO).
