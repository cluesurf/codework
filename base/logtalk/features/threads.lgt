:- object(parallel_sum).

    :- threaded.
    :- public(total/1).

    total(Total) :-
        threaded((
            sum_list([1, 2, 3], Part1),
            sum_list([4, 5, 6], Part2)
        )),
        Total is Part1 + Part2.

    sum_list([], 0).
    sum_list([H|T], S) :- sum_list(T, R), S is H + R.

:- end_object.
