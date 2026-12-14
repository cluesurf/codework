:- object(list_solver).

    :- public(solve_suffix/1).

    solve_suffix(Target) :-
        lists::append([1, 2], Target, [1, 2, 3, 4]).

:- end_object.
