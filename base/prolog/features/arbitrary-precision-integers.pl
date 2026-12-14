factorial(0, 1) :- !.
factorial(N, Result) :-
    N > 0,
    Previous is N - 1,
    factorial(Previous, SubResult),
    Result is N * SubResult.

main :-
    Power is 2 ^ 100,
    factorial(30, Fact30),
    Power =:= 1267650600228229401496703205376,
    Fact30 =:= 265252859812191058636308480000000,
    format('2^100 = ~d~n30!   = ~d~n', [Power, Fact30]).
