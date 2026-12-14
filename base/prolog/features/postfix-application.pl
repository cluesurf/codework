:- op(400, yf, plus).
:- op(400, yf, times).

eval_postfix((A, B) plus, Result) :-
    eval_postfix(A, Left),
    eval_postfix(B, Right),
    Result is Left + Right.
eval_postfix((A, B) times, Result) :-
    eval_postfix(A, Left),
    eval_postfix(B, Right),
    Result is Left * Right.
eval_postfix(Number, Number) :-
    number(Number).

compute_scaled(A, B, C, Result) :-
    eval_postfix(((A, B) plus, C) times, Result).

main :-
    compute_scaled(3, 4, 5, First),
    compute_scaled(2, 6, 3, Second),
    First =:= 35,
    Second =:= 24,
    format('~d ~d~n', [First, Second]).
