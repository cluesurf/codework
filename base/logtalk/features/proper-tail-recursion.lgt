:- object(summation).

    :- public(sum_to/3).

    sum_to(0, Acc, Acc) :-
        !.
    sum_to(N, Acc, Total) :-
        N > 0,
        NextN is N - 1,
        NextAcc is Acc + N,
        sum_to(NextN, NextAcc, Total).

:- end_object.
