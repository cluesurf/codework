http_label(200, "ok") :- !.
http_label(404, "not_found") :- !.
http_label(500, "server_error") :- !.
http_label(_, "other").

main :-
    http_label(200, L1),
    http_label(404, L2),
    http_label(418, L3),
    L1 == "ok",
    L2 == "not_found",
    L3 == "other",
    format('~s ~s ~s~n', [L1, L2, L3]).
