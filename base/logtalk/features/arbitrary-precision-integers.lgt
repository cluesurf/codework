:- object(big_ints).

    :- public([power_two_100/1, factorial/2]).

    power_two_100(Result) :-
        Result is 2 ** 100.

    factorial(0, 1) :- !.
    factorial(N, Result) :-
        N > 0,
        Prev is N - 1,
        factorial(Prev, Sub),
        Result is N * Sub.

:- end_object.
