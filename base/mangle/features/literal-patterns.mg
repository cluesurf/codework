status_code(200).
status_code(404).
status_code(500).
status_code(418).

http_label(200, "ok").
http_label(404, "not found").
http_label(500, "server error").
http_label(Code, "other") :-
  status_code(Code),
  Code != 200,
  Code != 404,
  Code != 500.
