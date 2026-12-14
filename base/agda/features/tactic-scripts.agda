module TacticScripts where

open import Data.List using ([]; _∷_)
open import Data.Nat using (ℕ; _+_)
open import Data.Nat.Tactic.RingSolver using (solve; solve-∀)
open import Relation.Binary.PropositionalEquality using (_≡_)

-- `Data.Nat.Tactic.RingSolver` (agda-stdlib) discharges arithmetic goals via reflection.
addZero : ∀ (n : ℕ) → n + 0 ≡ n
addZero = solve-∀

addZeroExplicit : ∀ (n : ℕ) → n + 0 ≡ n
addZeroExplicit n = solve (n ∷ [])
