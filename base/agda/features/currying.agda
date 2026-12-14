module Currying where

open import Data.Nat using (ℕ; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

multiply : ℕ → ℕ → ℕ
multiply a b = a * b

double : ℕ → ℕ
double = multiply 2

result : ℕ
result = double 9

checkResult : result ≡ 18
checkResult = refl
