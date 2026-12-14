record_sign(Number, LogIn, LogOut) :-
    (   Number > 0
    ->  Label = "pos"
    ;   Number =:= 0
    ->  Label = "zero"
    ;   Label = "neg"
    ),
    append(LogIn, [Label], LogOut).

main :-
    record_sign(4, [], Log1),
    record_sign(0, [], Log2),
    record_sign(-9, [], Log3),
    Log1 == ["pos"],
    Log2 == ["zero"],
    Log3 == ["neg"],
    format('~w ~w ~w~n', [Log1, Log2, Log3]).
