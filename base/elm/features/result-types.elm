module ResultTypes exposing (parsePort, samples)


parsePort : String -> Result String Int
parsePort text =
    case String.toInt text of
        Nothing ->
            Err "invalid port"

        Just portNumber ->
            if portNumber >= 1 && portNumber <= 65535 then
                Ok portNumber

            else
                Err "out of range"


samples : ( Result String Int, Result String Int, Result String Int )
samples =
    ( parsePort "8080"
    , parsePort "0"
    , parsePort "abc"
    )
