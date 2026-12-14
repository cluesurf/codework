module DependentPatternMatching where

open import Data.Nat using (ℕ; zero; suc)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

data Vec (A : Set) : ℕ → Set where
  []  : Vec A zero
  _∷_ : ∀ {n} → A → Vec A n → Vec A (suc n)

infixr 5 _∷_

-- The index `suc k` rules out `[]` statically, so matching `x ∷ _` is total.
safeHead : ∀ {A : Set} {k : ℕ} → Vec A (suc k) → A
safeHead (x ∷ _) = x

sample : safeHead (10 ∷ []) ≡ 10
sample = refl
-- Calling `safeHead []` fails at compile time because `0 ≢ suc k`.
