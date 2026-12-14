module [http_label]

http_label : U16 -> Str
http_label = |code|
    when code is
        200 -> "ok"
        404 -> "not_found"
        500 -> "server_error"
        _ -> "other"

expect http_label(200) == "ok"
expect http_label(404) == "not_found"
expect http_label(418) == "other"
