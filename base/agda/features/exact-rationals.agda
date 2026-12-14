module ExactRationals where

open import Data.Integer using (+_)
open import Data.Rational using (ℚ; _/_; _+_; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- `Data.Rational` maintains exact reduced fractions with coprime denominators.
sumSample : ℚ
sumSample = (+ 1 / 3) + (+ 1 / 6)

productSample : ℚ
productSample = (+ 2 / 3) * (+ 9 / 4)

checkSum : sumSample ≡ (+ 1 / 2)
checkSum = refl

checkProduct : productSample ≡ (+ 3 / 2)
checkProduct = refl
