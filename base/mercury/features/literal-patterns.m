:- module literal_patterns.
:- interface.
:- import_module io.

:- func http_label(int) = string.
:- pred main(io::di, io::uo) is det.

:- implementation.
:- import_module list, string.

:- pred known_http_label(int::in, string::out) is semidet.
known_http_label(200, "ok").
known_http_label(404, "not_found").
known_http_label(500, "server_error").

http_label(Code) =
    ( if known_http_label(Code, Label) then Label else "other" ).

main(!IO) :-
    io.format("200=%s 404=%s 418=%s\n",
        [s(http_label(200)), s(http_label(404)), s(http_label(418))], !IO).
