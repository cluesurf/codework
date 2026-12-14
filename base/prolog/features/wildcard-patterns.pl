middle((_, Second, _), Second).

main :-
    middle((1, 42, 9), Number),
    middle(("a", "b", "c"), Text),
    Number =:= 42,
    Text == "b",
    format('~w ~s~n', [Number, Text]).
