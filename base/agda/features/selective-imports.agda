module SelectiveImports where

open import Data.Bool using (if_then_else_)
open import Data.Integer using (ℤ; +_; -_; _≤?_; ∣_∣)
open import Data.Nat using (ℕ)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)
open import Relation.Nullary.Decidable using (does)

module Stats where
  min : ℤ → ℤ → ℤ
  min a b = if does (a ≤? b) then a else b

  max : ℤ → ℤ → ℤ
  max a b = if does (a ≤? b) then b else a

  absVal : ℤ → ℕ
  absVal x = ∣ x ∣

open Stats using (min; max)

minSample : min (+ 3) (+ 7) ≡ + 3
minSample = refl

maxSample : max (+ 3) (+ 7) ≡ + 7
maxSample = refl
-- Referencing `absVal` here is a compile-time not-in-scope error.
