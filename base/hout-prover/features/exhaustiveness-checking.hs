{-# OPTIONS_GHC -Werror=incomplete-patterns #-}
data TrafficLight = Red | Yellow | Green deriving (Show)

nextLight :: TrafficLight -> TrafficLight
nextLight Red    = Green
nextLight Green  = Yellow
nextLight Yellow = Red

main :: IO ()
main = print (nextLight Red)
