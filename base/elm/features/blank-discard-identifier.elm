module BlankDiscardIdentifier exposing (samples, secondValue)


secondValue : ( a, b ) -> b
secondValue ( _, value ) =
    value


samples : ( Int, String )
samples =
    ( secondValue ( 10, 42 )
    , secondValue ( "skip", "keep" )
    )
