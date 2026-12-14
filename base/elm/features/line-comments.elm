module LineComments exposing (doubleValue, samples)


-- Return twice the given integer input.
doubleValue : Int -> Int
doubleValue n =
    n * 2 -- multiply by 2


samples : ( Int, Int )
samples =
    ( doubleValue 6
    , doubleValue (-3)
    )
