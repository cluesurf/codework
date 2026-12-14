module ShortCircuitLogic exposing (safeDivides, samples)


safeDivides : Int -> Int -> Bool
safeDivides divisor dividend =
    divisor /= 0 && modBy divisor dividend == 0


-- Elm's `&&` and `||` short-circuit so the right-hand operand is skipped
-- whenever the left-hand operand already determines the boolean result.
expensiveCheck : () -> Bool
expensiveCheck () =
    List.sum (List.range 1 100000) == 0


samples : ( Bool, Bool )
samples =
    ( safeDivides 0 10
    , True || expensiveCheck ()
    )
