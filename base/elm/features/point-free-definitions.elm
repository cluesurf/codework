module PointFreeDefinitions exposing (samples, sumOfSquares)


square : Int -> Int
square n =
    n * n


sumOfSquares : List Int -> Int
sumOfSquares =
    List.map square >> List.sum


samples : ( Int, Int )
samples =
    ( sumOfSquares [ 1, 2, 3, 4 ]
    , sumOfSquares [ 3, 4 ]
    )
