:- object(vehicle).
    :- public([wheels/1, describe/1]).
    wheels(4).
    describe(Text) :-
        ::wheels(Count),
        atomic_list_concat([Count, ' wheels'], Text).
:- end_object.

:- object(bike, extends(vehicle)).
    wheels(2).
:- end_object.
