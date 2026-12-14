module RecursiveTypes where

open import Data.Nat using (ℕ; _+_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

data IntList : Set where
  empty : IntList
  cons  : ℕ → IntList → IntList

sumList : IntList → ℕ
sumList empty       = 0
sumList (cons x xs) = x + sumList xs

sampleSum : sumList (cons 1 (cons 2 (cons 3 empty))) ≡ 6
sampleSum = refl

emptySum : sumList empty ≡ 0
emptySum = refl
