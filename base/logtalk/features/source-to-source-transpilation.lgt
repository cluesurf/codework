% Transpiles to portable ISO Prolog source via logtalk_compile(greeter).
:- object(greeter).

    :- public(greet/2).
    :- mode(greet(+atom, -atom), one).

    greet(Name, Message) :-
        atomic_list_concat(['Hello, ', Name, '!'], Message).

:- end_object.
