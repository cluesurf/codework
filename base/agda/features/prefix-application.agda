module PrefixApplication where

open import Data.Nat using (ℕ; _+_; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

computeScaled : ℕ → ℕ → ℕ → ℕ
computeScaled a b c = _*_ (_+_ a b) c

firstSample : computeScaled 3 4 5 ≡ 35
firstSample = refl

secondSample : computeScaled 2 6 3 ≡ 24
secondSample = refl
