:- module null_safety.
:- interface.
:- import_module io, maybe.

:- func find_city(string) = maybe(string).
:- func city_or_unknown(string) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

find_city(Code) =
    ( if Code = "BKY" then yes("Berkeley") else no ).

city_or_unknown(Code) = City :-
    MaybeCity = find_city(Code),
    (
        MaybeCity = yes(Found),
        City = Found
    ;
        MaybeCity = no,
        City = "unknown"
    ).

main(!IO) :-
    io.format("BKY -> %s, ZZZ -> %s\n",
        [s(city_or_unknown("BKY")), s(city_or_unknown("ZZZ"))], !IO).
