module AliasPatterns exposing (inspect, samples)


inspect : ( Int, Int ) -> ( Int, ( Int, Int ) )
inspect pair =
    case pair of
        ( x, y ) as whole ->
            ( x + y, whole )


samples : ( ( Int, ( Int, Int ) ), ( Int, ( Int, Int ) ) )
samples =
    ( inspect ( 3, 7 )
    , inspect ( 0, 5 )
    )
