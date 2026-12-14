% Last-call optimization with a deterministic cut runs in O(1) stack space.
sum_to(0, Accumulator, Accumulator) :- !.
sum_to(N, Accumulator, Total) :-
    NextAccumulator is Accumulator + N,
    NextN is N - 1,
    sum_to(NextN, NextAccumulator, Total).

main :-
    sum_to(100000, 0, Total),
    Total =:= 5000050000,
    format('sum_to(100000) = ~d~n', [Total]).
