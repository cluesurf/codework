% Every Prolog operator can be written in canonical prefix functor form.
compute_scaled(A, B, C, Result) :-
    Result is '*'('+'(A, B), C).

main :-
    compute_scaled(3, 4, 5, First),
    compute_scaled(2, 6, 3, Second),
    First =:= 35,
    Second =:= 24,
    format('~d ~d~n', [First, Second]).
