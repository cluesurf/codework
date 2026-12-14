one_million(1_000_000).

main :-
    one_million(Separated),
    Separated =:= 1000000,
    format('1_000_000 == 1000000 -> true (~d)~n', [Separated]).
