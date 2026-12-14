:- object(bindings).

    :- public(run/2).
    :- private(counter/1).
    :- dynamic(counter/1).

    counter(0).

    run(Next, Count) :-
        Base = 10,
        Next is Base + 5,
        retract(counter(_)),
        asserta(counter(2)),
        counter(Count).

:- end_object.
