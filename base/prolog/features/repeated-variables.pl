% Repeating X in the clause head unifies both positions automatically.
same_pair((X, X), true) :- !.
same_pair((_, _), false).

main :-
    same_pair((7, 7), Same),
    same_pair((7, 8), Different),
    Same == true,
    Different == false,
    format('~w ~w~n', [Same, Different]).
