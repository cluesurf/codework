module SignificantIndentation exposing (classifySign, samples)


classifySign : Int -> String
classifySign n =
    case compare n 0 of
        GT ->
            "positive"

        EQ ->
            "zero"

        LT ->
            "negative"


samples : ( String, String, String )
samples =
    ( classifySign 5
    , classifySign 0
    , classifySign (-2)
    )
