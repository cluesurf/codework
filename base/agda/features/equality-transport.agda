module EqualityTransport where

open import Data.Integer using (ℤ; +_)
open import Data.Nat using (ℕ; _+_)
open import Data.Vec using (Vec; []; _∷_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

transportVec : ∀ {A : Set} {n m : ℕ} → n ≡ m → Vec A n → Vec A m
transportVec refl v = v

sampleVec : Vec ℤ (2 + 1)
sampleVec = + 10 ∷ + 20 ∷ + 30 ∷ []

eqThree : 2 + 1 ≡ 3
eqThree = refl

resized : Vec ℤ 3
resized = transportVec eqThree sampleVec

transportRefl : ∀ {n} (v : Vec ℤ n) → transportVec refl v ≡ v
transportRefl _ = refl
