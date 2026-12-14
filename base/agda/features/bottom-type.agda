module BottomType where

open import Data.Empty using (⊥; ⊥-elim)
open import Data.Nat using (ℕ; zero; suc)
open import Relation.Binary.PropositionalEquality using (_≡_; _≢_; refl)

-- The empty type `⊥` is Agda's bottom type and eliminates into any type `A`.
fail : ∀ {A : Set} → ⊥ → A
fail = ⊥-elim

requirePositive : (n : ℕ) → n ≢ 0 → ℕ
requirePositive zero    nonzero = fail (nonzero refl)
requirePositive (suc k) _       = suc k

eight : ℕ
eight = requirePositive 8 (λ ())
