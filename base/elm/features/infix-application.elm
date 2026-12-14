module InfixApplication exposing (divides, samples)


divides : Int -> Int -> Bool
divides divisor dividend =
    modBy divisor dividend == 0


-- Elm 0.19 reserves infix notation for built-in operators such as |> and ==
-- rather than arbitrary backtick function names.
samples : ( Bool, Bool )
samples =
    ( 12 |> divides 3
    , 12 |> divides 5
    )
