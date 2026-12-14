module Destructuring where

open import Data.Nat using (ℕ; _+_)
open import Data.Product using (_×_; _,_)
open import Data.String using (String)

record Point : Set where
  constructor mkPoint
  field
    x : ℕ
    y : ℕ

sumAndName : Point → String × ℕ → String × ℕ
sumAndName pt entry =
  let (mkPoint x y)  = pt
      (name , score) = entry
  in name , (x + y + score)

sample : String × ℕ
sample = sumAndName (mkPoint 3 4) ("Ada" , 42)
