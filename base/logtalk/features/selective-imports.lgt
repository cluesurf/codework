:- object(stats).
    :- public([min/3, max/3, abs_val/2]).
    min(A, B, M) :- (A =< B -> M = A ; M = B).
    max(A, B, M) :- (A >= B -> M = A ; M = B).
    abs_val(X, A) :- A is abs(X).
:- end_object.

:- object(consumer).
    :- uses(stats, [min/3, max/3]).
    :- public(demo/1).
    demo(Low) :-
        min(3, 7, Low).
:- end_object.
