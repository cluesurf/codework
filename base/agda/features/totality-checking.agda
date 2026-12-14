{-# OPTIONS --safe #-}
module TotalityChecking where

open import Data.List using (List; []; _∷_)
open import Data.Nat using (ℕ; zero; suc)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- Under `--safe`, Agda requires every definition to pass both coverage
-- and structural termination checking with zero escape hatches.
lengthTotal : ∀ {A : Set} → List A → ℕ
lengthTotal []       = zero
lengthTotal (_ ∷ xs) = suc (lengthTotal xs)

checkLength : lengthTotal (1 ∷ 2 ∷ 3 ∷ []) ≡ 3
checkLength = refl
