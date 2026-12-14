module IrrefutablePatternChecks exposing (sumPair, unwrapOrZero)


-- Single-constructor tuple patterns are irrefutable and accepted in `let`.
sumPair : ( Int, Int ) -> Int
sumPair pair =
    let
        ( x, y ) =
            pair
    in
    x + y


-- Refutable patterns such as `let (Just v) = maybeValue` are rejected at
-- compile time with PARTIAL PATTERN; use `case` to handle every branch.
unwrapOrZero : Maybe Int -> Int
unwrapOrZero maybeValue =
    case maybeValue of
        Just value ->
            value

        Nothing ->
            0
