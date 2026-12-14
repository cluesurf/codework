max_value(X, Y, X) :- X >= Y, !.
max_value(_, Y, Y).

main :-
    findall(Result, max_value(9, 4, Result), FirstSolutions),
    findall(Result, max_value(3, 8, Result), SecondSolutions),
    FirstSolutions == [9],
    SecondSolutions == [8],
    format('~w ~w~n', [FirstSolutions, SecondSolutions]).
