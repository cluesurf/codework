module AliasPatterns where

open import Data.Nat using (ℕ; _+_)
open import Data.Product using (_×_; _,_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

inspectPair : ℕ × ℕ → ℕ × (ℕ × ℕ)
inspectPair whole@(x , y) = (x + y) , whole

firstSample : inspectPair (3 , 7) ≡ (10 , (3 , 7))
firstSample = refl

secondSample : inspectPair (0 , 5) ≡ (5 , (0 , 5))
secondSample = refl
