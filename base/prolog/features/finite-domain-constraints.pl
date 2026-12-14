:- use_module(library(clpfd)).

solve_ordered([A, B, C]) :-
    [A, B, C] ins 1..3,
    all_different([A, B, C]),
    A #< B,
    B #< C,
    label([A, B, C]).

main :-
    solve_ordered(Solution),
    Solution == [1, 2, 3],
    writeln(Solution).
