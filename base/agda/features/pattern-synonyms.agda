module PatternSynonyms where

open import Data.Bool using (Bool; true; false)
open import Data.Nat using (ℕ)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Point : Set where
  constructor mkPoint
  field
    x : ℕ
    y : ℕ

pattern Origin = mkPoint 0 0

isOrigin : Point → Bool
isOrigin Origin = true
isOrigin _      = false

originPoint : Point
originPoint = Origin

checkOrigin : isOrigin (mkPoint 0 0) ≡ true
checkOrigin = refl

checkMoved : isOrigin (mkPoint 1 0) ≡ false
checkMoved = refl
