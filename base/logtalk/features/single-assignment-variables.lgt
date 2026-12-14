:- object(single_assign).

    :- public(verify/1).

    verify(Status) :-
        Answer = 42,
        Answer = 42,
        (Answer = 99 -> Status = conflict ; Status = consistent).

:- end_object.
