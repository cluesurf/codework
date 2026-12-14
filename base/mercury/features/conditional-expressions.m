:- module conditional_expressions.
:- interface.
:- import_module io.

:- func classify(int) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module int, list, string.

classify(Temperature) = Tier :-
    Tier = ( if Temperature >= 30 then
        "hot"
    else if Temperature >= 15 then
        "mild"
    else
        "cold"
    ).

main(!IO) :-
    io.format("32 -> %s, 20 -> %s, 5 -> %s\n",
        [s(classify(32)), s(classify(20)), s(classify(5))], !IO).
