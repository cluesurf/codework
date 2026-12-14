module Enums

type traffic_light =
  | Red
  | Yellow
  | Green

let next_light (light : traffic_light) : traffic_light =
  match light with
  | Red -> Green
  | Green -> Yellow
  | Yellow -> Red

let verify_cycle () : Lemma
  (next_light Red == Green /\
   next_light Green == Yellow /\
   next_light Yellow == Red) = ()
