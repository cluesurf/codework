module NullSafety exposing (cityOrUnknown, findCity, samples)


findCity : String -> Maybe String
findCity code =
    case code of
        "BKY" ->
            Just "Berkeley"

        _ ->
            Nothing


cityOrUnknown : String -> String
cityOrUnknown code =
    findCity code
        |> Maybe.withDefault "unknown"


samples : ( String, String )
samples =
    ( cityOrUnknown "BKY"
    , cityOrUnknown "ZZZ"
    )
