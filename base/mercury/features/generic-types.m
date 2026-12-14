:- module generic_types.
:- interface.
:- import_module io, list.

:- func first_or_default(list(T), T) = T.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module string.

first_or_default([], Fallback) = Fallback.
first_or_default([Head | _], _) = Head.

main(!IO) :-
    FirstNumber = first_or_default([10, 20], 0),
    FirstWord = first_or_default([], "none"),
    io.format("number=%d word=%s\n", [i(FirstNumber), s(FirstWord)], !IO).
