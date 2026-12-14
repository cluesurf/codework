module PostfixApplication where

open import Data.Nat using (ℕ) renaming (_+_ to add; _*_ to mul)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

infix 6 _,_+
infix 7 _,_*

_,_+ : ℕ → ℕ → ℕ
a , b + = add a b

_,_* : ℕ → ℕ → ℕ
a , b * = mul a b

computeScaled : ℕ → ℕ → ℕ → ℕ
computeScaled a b c = (a , b +) , c *

firstSample : computeScaled 3 4 5 ≡ 35
firstSample = refl

secondSample : computeScaled 2 6 3 ≡ 24
secondSample = refl
