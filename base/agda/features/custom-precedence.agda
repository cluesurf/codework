module CustomPrecedence where

open import Data.Nat using (ℕ; _+_; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

infixl 8 _+++_

_+++_ : ℕ → ℕ → ℕ
a +++ b = a * b + 1

firstResult : ℕ
firstResult = 1 + 2 +++ 3

secondResult : ℕ
secondResult = 2 +++ 3 + 1

checkFirst : firstResult ≡ 8
checkFirst = refl

checkSecond : secondResult ≡ 8
checkSecond = refl
