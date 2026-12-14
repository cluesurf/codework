:- object(unify_demo).

    :- public(match_terms/3).

    match_terms(X, Y, Z) :-
        pair(X, node(3, Y)) = pair(10, node(Z, 20)).

:- end_object.
