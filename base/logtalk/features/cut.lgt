:- object(bounds).

    :- public(max_value/3).

    max_value(X, Y, X) :-
        X >= Y,
        !.
    max_value(_, Y, Y).

:- end_object.
