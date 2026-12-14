module Destructuring exposing (Point(..), unpacked)


type Point
    = Point Int Int


unpacked : ( Int, Int, ( String, Int ) )
unpacked =
    let
        (Point x y) =
            Point 3 4

        ( name, score ) =
            ( "Ada", 42 )
    in
    ( x, y, ( name, score ) )
