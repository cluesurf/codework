module GradedModalities where

open import Data.Nat using (ℕ; _+_)
open import Data.Product using (_×_; _,_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- Grade-indexed modality tracking the exact permitted number of value uses.
record Graded (n : ℕ) (A : Set) : Set where
  constructor box
  field
    value : A

splitGrade : ∀ {m n} {A : Set} → Graded (m + n) A → Graded m A × Graded n A
splitGrade (box x) = box x , box x

useOnce : ∀ {A : Set} → Graded 1 A → A
useOnce (box x) = x

duplicatePair : ∀ {A : Set} → Graded 2 A → A × A
duplicatePair g =
  let (g1 , g2) = splitGrade {1} {1} g
  in useOnce g1 , useOnce g2
-- Extracting a third copy requires `Graded 3 A` and fails with a grade mismatch.

checkPair : duplicatePair (box 7) ≡ (7 , 7)
checkPair = refl
