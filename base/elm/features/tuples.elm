module Tuples exposing (entry, firstElement, secondElement)


entry : ( String, Int )
entry =
    ( "Ada", 1843 )


firstElement : String
firstElement =
    Tuple.first entry


secondElement : Int
secondElement =
    Tuple.second entry
