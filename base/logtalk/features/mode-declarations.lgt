:- object(adder).

    :- public(add_pair/3).
    :- mode(add_pair(+integer, +integer, -integer), one).
    :- mode(add_pair(+integer, -integer, +integer), one).

    add_pair(X, Y, Sum) :-
        (   var(Sum) ->
            Sum is X + Y
        ;   Y is Sum - X
        ).

:- end_object.
