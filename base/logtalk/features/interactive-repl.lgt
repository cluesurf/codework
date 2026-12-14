% Interactive Logtalk top-level session:
% ?- X = 21, Y is X * 2.
% X = 21, Y = 42.

:- object(repl_demo).
    :- public(session/2).
    session(X, Y) :-
        X = 21,
        Y is X * 2.
:- end_object.
