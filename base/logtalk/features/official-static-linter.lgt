:- set_logtalk_flag(singleton_variables, warning).
:- set_logtalk_flag(suspicious_calls, warning).

:- object(lint_sample).

    :- public(check_flag/2).

    check_flag(Flag, Result) :-
        Temp = 5,
        (Flag == true -> Result = true ; Result = false).

:- end_object.
