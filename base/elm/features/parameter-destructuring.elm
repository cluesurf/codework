module ParameterDestructuring exposing (manhattan, samples)


manhattan : { x : Int, y : Int } -> Int
manhattan { x, y } =
    abs x + abs y


samples : ( Int, Int )
samples =
    ( manhattan { x = -3, y = 4 }
    , manhattan { x = 0, y = 5 }
    )
