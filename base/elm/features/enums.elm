module Enums exposing (TrafficLight(..), nextLight, samples)


type TrafficLight
    = Red
    | Yellow
    | Green


nextLight : TrafficLight -> TrafficLight
nextLight light =
    case light of
        Red ->
            Green

        Green ->
            Yellow

        Yellow ->
            Red


samples : ( TrafficLight, TrafficLight, TrafficLight )
samples =
    ( nextLight Red
    , nextLight Green
    , nextLight Yellow
    )
