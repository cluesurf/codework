:- object(secret_counter).

    :- public(next/1).
    :- private(count/1).
    :- dynamic(count/1).

    count(0).

    next(Next) :-
        retract(count(Current)),
        Next is Current + 1,
        asserta(count(Next)).

:- end_object.
