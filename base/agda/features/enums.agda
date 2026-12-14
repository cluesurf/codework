module Enums where

open import Relation.Binary.PropositionalEquality using (_≡_; refl)

data TrafficLight : Set where
  red    : TrafficLight
  yellow : TrafficLight
  green  : TrafficLight

nextLight : TrafficLight → TrafficLight
nextLight red    = green
nextLight green  = yellow
nextLight yellow = red

fromRed : nextLight red ≡ green
fromRed = refl

fromGreen : nextLight green ≡ yellow
fromGreen = refl

fromYellow : nextLight yellow ≡ red
fromYellow = refl
