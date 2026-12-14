module HigherRankTypes where

open import Data.List using (List; []; _∷_; length)
open import Data.Nat using (ℕ)
open import Data.Product using (_×_; _,_)
open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

applyToBoth : (∀ {A : Set} → List A → ℕ) → List ℕ → List String → ℕ × ℕ
applyToBoth transform numbers words =
  transform numbers , transform words

lengths : ℕ × ℕ
lengths = applyToBoth length (1 ∷ 2 ∷ 3 ∷ []) ("a" ∷ "b" ∷ [])

checkLengths : lengths ≡ (3 , 2)
checkLengths = refl
