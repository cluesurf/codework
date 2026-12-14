partial_sum(Numbers) :-
    sum_list(Numbers, Total),
    thread_exit(Total).

threaded_sum(Left, Right, Combined) :-
    thread_create(partial_sum(Left), LeftThread, []),
    thread_create(partial_sum(Right), RightThread, []),
    thread_join(LeftThread, exited(LeftSum)),
    thread_join(RightThread, exited(RightSum)),
    Combined is LeftSum + RightSum.

main :-
    threaded_sum([1, 2, 3], [4, 5, 6], Total),
    Total =:= 21,
    format('total = ~d~n', [Total]).
