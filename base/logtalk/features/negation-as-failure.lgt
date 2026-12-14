:- object(birds).

    :- public(can_fly/1).

    bird(robin).
    bird(penguin).
    flightless(penguin).

    can_fly(Bird) :-
        bird(Bird),
        \+ flightless(Bird).

:- end_object.
