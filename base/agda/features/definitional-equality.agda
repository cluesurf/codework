module DefinitionalEquality where

open import Data.List using (List; []; _∷_; _++_)
open import Data.Nat using (ℕ; _+_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

addCheck : 2 + 3 ≡ 5
addCheck = refl

appendCheck : (1 ∷ 2 ∷ []) ++ (3 ∷ []) ≡ (1 ∷ 2 ∷ 3 ∷ [])
appendCheck = refl
