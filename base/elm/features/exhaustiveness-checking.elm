module ExhaustivenessChecking exposing (TrafficLight(..), nextLight, samples)


type TrafficLight
    = Red
    | Yellow
    | Green


-- Omitting any TrafficLight variant triggers a compile-time MISSING PATTERNS error.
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
    ( nextLight Red, nextLight Green, nextLight Yellow )
