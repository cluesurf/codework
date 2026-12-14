module SumTypes exposing (Shape(..), area, samples)


type Shape
    = Circle Float
    | Rectangle Float Float


area : Shape -> Float
area shape =
    case shape of
        Circle radius ->
            pi * radius * radius

        Rectangle width height ->
            width * height


samples : ( Float, Float )
samples =
    ( area (Circle 2.0)
    , area (Rectangle 3.0 4.0)
    )
