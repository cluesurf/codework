:- protocol(greeter).
    :- public(greet/2).
:- end_protocol.

:- object(friendly_greeter, implements(greeter)).
    greet(Name, Message) :-
        atomic_list_concat(['Hello, ', Name, '!'], Message).
:- end_object.
