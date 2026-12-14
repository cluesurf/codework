module LiteralPatterns exposing (httpLabel, samples)


httpLabel : Int -> String
httpLabel code =
    case code of
        200 ->
            "ok"

        404 ->
            "not_found"

        500 ->
            "server_error"

        _ ->
            "other"


samples : ( String, String, String )
samples =
    ( httpLabel 200
    , httpLabel 404
    , httpLabel 418
    )
