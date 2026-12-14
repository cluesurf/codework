:- module tuples.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

main(!IO) :-
    Pair = {"Ada", 1843},
    {Name, Year} = Pair,
    io.format("first=%s second=%d\n", [s(Name), i(Year)], !IO).
