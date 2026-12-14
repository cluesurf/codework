:- object(worker).

    :- public([count/1, step/1, upgrade/0]).
    :- dynamic(count/1).

    count(5).

    step(Next) :-
        retract(count(C)),
        Next is C + 1,
        asserta(count(Next)).

    upgrade :-
        logtalk_load(worker_v2, [reload(always)]).

:- end_object.
