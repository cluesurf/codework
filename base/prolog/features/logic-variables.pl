% Prolog solves append/3 relationally for any unknown argument position.
solve_suffix(Prefix, FullList, Target) :-
    append(Prefix, Target, FullList).

main :-
    solve_suffix([1, 2], [1, 2, 3, 4], Target),
    Target == [3, 4],
    format('target = ~w~n', [Target]).
