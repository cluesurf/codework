:- object(dynamic_proxy).

    :- public(forward/1).

    forward(Message) :-
        Message =.. [Method|Args],
        lists::append(CallArgs, [Result], Args),
        atomic_list_concat(CallArgs, ',', Joined),
        atomic_list_concat(['called:', Method, '(', Joined, ')'], Result).

:- end_object.
