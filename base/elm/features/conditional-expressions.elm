module ConditionalExpressions exposing (classify, samples)


classify : Int -> String
classify temperature =
    let
        tier =
            if temperature >= 30 then
                "hot"

            else if temperature >= 15 then
                "mild"

            else
                "cold"
    in
    tier


samples : ( String, String, String )
samples =
    ( classify 32
    , classify 20
    , classify 5
    )
