:- use_module(library(statistics)).

fib(0, 0) :- !.
fib(1, 1) :- !.
fib(N, Result) :-
    N1 is N - 1,
    N2 is N - 2,
    fib(N1, First),
    fib(N2, Second),
    Result is First + Second.

profile_run(Result) :-
    profile(fib(30, Result)).

main :-
    fib(10, Small),
    Small =:= 55,
    format('fib(10) = ~d~n', [Small]).
