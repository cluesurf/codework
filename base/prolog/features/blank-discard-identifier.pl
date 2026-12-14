second_value((_, Second), Second).

main :-
    second_value((10, 42), Number),
    second_value(("skip", "keep"), Text),
    Number =:= 42,
    Text == "keep",
    format('~w ~s~n', [Number, Text]).
