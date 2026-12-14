:- object(http_status).

    :- public(http_label/2).

    http_label(200, ok) :- !.
    http_label(404, not_found) :- !.
    http_label(500, server_error) :- !.
    http_label(_, other).

:- end_object.
