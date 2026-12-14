module WildcardPatterns exposing (middle, samples)


middle : ( a, b, c ) -> b
middle ( _, y, _ ) =
    y


samples : ( Int, String )
samples =
    ( middle ( 1, 42, 9 )
    , middle ( "a", "b", "c" )
    )
