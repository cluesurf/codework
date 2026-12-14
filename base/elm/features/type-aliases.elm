module TypeAliases exposing (Point2D, manhattan, sample)


type alias Point2D =
    ( Float, Float )


manhattan : Point2D -> Float
manhattan ( x, y ) =
    abs x + abs y


sample : Float
sample =
    manhattan ( 3.0, 4.0 )
