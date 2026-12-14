manhattan(_{x: X, y: Y}, Distance) :-
    Distance is abs(X) + abs(Y).

main :-
    manhattan(_{x: -3, y: 4}, First),
    manhattan(_{x: 0, y: 5}, Second),
    First =:= 7,
    Second =:= 5,
    format('~d ~d~n', [First, Second]).
