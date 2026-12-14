module TaggedUnions exposing (Shape(..), area, samples)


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
    ( area (Circle 2.0)
    , area (Rect 3.0 4.0)
    )
