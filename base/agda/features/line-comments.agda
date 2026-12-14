module LineComments where

open import Data.Integer using (ℤ; +_; -_; _*_)

-- Multiply an integer by two using exact arithmetic.
doubleValue : ℤ → ℤ
doubleValue n = (+ 2) * n  -- scales the input value by 2

positiveDouble : ℤ
positiveDouble = doubleValue (+ 6)

negativeDouble : ℤ
negativeDouble = doubleValue (- (+ 3))
