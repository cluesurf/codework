module DigitSeparators where

open import Data.Nat using (ℕ)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

oneMillion : ℕ
oneMillion = 1_000_000

sameValue : oneMillion ≡ 1000000
sameValue = refl
