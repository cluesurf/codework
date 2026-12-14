module NestedFunctions exposing (hypotenuse, samples)


hypotenuse : Float -> Float -> Float
hypotenuse width height =
    let
        square : Float -> Float
        square value =
            value * value
    in
    sqrt (square width + square height)


samples : ( Float, Float )
samples =
    ( hypotenuse 3.0 4.0
    , hypotenuse 5.0 12.0
    )
