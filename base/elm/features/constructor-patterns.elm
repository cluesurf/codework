module ConstructorPatterns exposing (Shape(..), area, samples)


type Shape
    = Circle Float
    | Rect Float Float


area : Shape -> Float
area shape =
    case shape of
        Circle radius ->
            pi * radius * radius

        Rect width height ->
            width * height


samples : ( Float, Float )
samples =
    ( area (Rect 3.0 4.0)
    , area (Circle 2.0)
    )
