module GenericTypes exposing (firstOrDefault, samples)


firstOrDefault : List a -> a -> a
firstOrDefault items fallback =
    case items of
        first :: _ ->
            first

        [] ->
            fallback


samples : ( Int, String )
samples =
    ( firstOrDefault [ 10, 20 ] 0
    , firstOrDefault [] "none"
    )
