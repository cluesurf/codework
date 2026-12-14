module ExpressionOrientedGrammar exposing (parity, samples)


parity : Int -> String
parity value =
    let
        label =
            if modBy 2 value == 0 then
                "even"

            else
                "odd"
    in
    label


samples : ( String, String )
samples =
    ( parity 4
    , parity 7
    )
