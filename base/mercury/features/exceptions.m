:- module exceptions.
:- interface.
:- import_module io.

:- pred main(io::di, io::uo) is cc_multi.

:- implementation.
:- import_module exception, int, list, string.

:- type non_positive_error
    --->    non_positive_error(string).

:- func parse_positive(string) = int.
parse_positive(Text) = Value :-
    ( if string.to_int(Text, Parsed), Parsed > 0 then
        Value = Parsed
    else
        throw(non_positive_error(Text))
    ).

:- pred safe_positive(string::in, int::out) is cc_multi.
safe_positive(Text, Result) :-
    try [] (
        Parsed = parse_positive(Text)
    ) then (
        Result = Parsed
    ) catch non_positive_error(_) -> (
        Result = 0
    ).

main(!IO) :-
    safe_positive("12", Valid),
    safe_positive("-4", Fallback),
    io.format("valid=%d fallback=%d\n", [i(Valid), i(Fallback)], !IO).
