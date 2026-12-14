module ConditionalExpressions where

open import Data.Bool using (if_then_else_)
open import Data.Integer using (ℤ; +_; _≤?_)
open import Data.String using (String)
open import Relation.Nullary.Decidable using (does)

classify : ℤ → String
classify temp =
  let tier =
        if does (+ 30 ≤? temp) then "hot"
        else if does (+ 15 ≤? temp) then "mild"
        else "cold"
  in tier

hotSample : String
hotSample = classify (+ 32)

mildSample : String
mildSample = classify (+ 20)

coldSample : String
coldSample = classify (+ 5)
