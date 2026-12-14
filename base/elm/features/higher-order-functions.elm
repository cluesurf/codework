module HigherOrderFunctions exposing (applyTwice, samples)


applyTwice : (a -> a) -> a -> a
applyTwice transform value =
    transform (transform value)


samples : ( Int, Int )
samples =
    ( applyTwice (\x -> x + 3) 4
    , applyTwice (\x -> x * 2) 3
    )
