:- object(booleans).

    :- public(check/2).

    bool_not(true, false).
    bool_not(false, true).
    bool_and(true, true, true).
    bool_and(true, false, false).
    bool_and(false, _, false).
    bool_or(false, false, false).
    bool_or(true, _, true).
    bool_or(_, true, true).

    check(Ok, Failed) :-
        IsReady = true, HasError = false,
        bool_not(HasError, NoError), bool_and(IsReady, NoError, Ok),
        bool_not(IsReady, NotReady), bool_or(NotReady, HasError, Failed).

:- end_object.
