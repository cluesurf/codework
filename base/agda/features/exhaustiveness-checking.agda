module ExhaustivenessChecking where

open import Relation.Binary.PropositionalEquality using (_≡_; refl)

data TrafficLight : Set where
  red    : TrafficLight
  yellow : TrafficLight
  green  : TrafficLight

-- Omitting any constructor causes Agda's coverage checker to reject the function.
nextLight : TrafficLight → TrafficLight
nextLight red    = green
nextLight green  = yellow
nextLight yellow = red

cycleCheck : nextLight (nextLight (nextLight red)) ≡ red
cycleCheck = refl
