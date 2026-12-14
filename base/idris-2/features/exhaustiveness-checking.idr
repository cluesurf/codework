module ExhaustivenessChecking

%default total

data TrafficLight
  = Red
  | Yellow
  | Green

nextLight : TrafficLight -> TrafficLight
nextLight Red = Green
nextLight Green = Yellow
nextLight Yellow = Red

afterRed : TrafficLight
afterRed = nextLight Red
