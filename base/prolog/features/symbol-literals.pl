% Prolog atoms are interned symbols compared by identity with ==/2.
same_identity(Left, Right, true) :-
    Left == Right,
    !.
same_identity(_, _, false).

main :-
    Left = ready,
    Right = ready,
    Paused = paused,
    same_identity(Left, Right, Same),
    same_identity(Left, Paused, Different),
    Same == true,
    Different == false,
    format('same = ~w, different = ~w~n', [Same, Different]).
