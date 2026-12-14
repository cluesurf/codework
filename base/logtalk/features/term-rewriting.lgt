:- object(peano).

    :- public(normalize/2).

    step(add(zero, Y), Y).
    step(add(s(X), Y), s(add(X, Y))).
    step(s(X), s(X1)) :- step(X, X1).

    normalize(Term, Normal) :-
        (   step(Term, Next) ->
            normalize(Next, Normal)
        ;   Normal = Term
        ).

:- end_object.
