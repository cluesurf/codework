:- object(paths).

    :- public(platform_sep/1).

    :- if(current_prolog_flag(windows, true)).
        platform_sep('\\').
    :- else.
        platform_sep('/').
    :- endif.

:- end_object.
