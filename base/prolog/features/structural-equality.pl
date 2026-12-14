main :-
    Left = node("a", [1, 2]),
    Right = node("a", [1, 2]),
    Other = node("a", [1, 3]),
    (Left == Right -> Same = true ; Same = false),
    (Left == Other -> Different = true ; Different = false),
    Same == true,
    Different == false,
    format('equal=~w different=~w~n', [Same, Different]).
