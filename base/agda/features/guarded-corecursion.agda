{-# OPTIONS --guardedness #-}
module GuardedCorecursion where

open import Data.List using (List; []; _∷_)
open import Data.Nat using (ℕ; zero; suc)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Stream (A : Set) : Set where
  coinductive
  field
    head : A
    tail : Stream A

open Stream

-- Productive: every corecursive call sits under the `tail` copattern.
ones : Stream ℕ
head ones = 1
tail ones = ones

take : ∀ {A : Set} → ℕ → Stream A → List A
take zero    _ = []
take (suc n) s = head s ∷ take n (tail s)

firstThree : take 3 ones ≡ (1 ∷ 1 ∷ 1 ∷ [])
firstThree = refl
-- Unguarded `bad = tail bad` is rejected by Agda's productivity checker.
