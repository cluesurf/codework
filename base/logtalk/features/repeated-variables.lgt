:- object(pairs).

    :- public(same_pair/2).

    same_pair((X, X), true) :-
        !.
    same_pair(_, false).

:- end_object.
