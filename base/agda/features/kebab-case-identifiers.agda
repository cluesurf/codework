module KebabCaseIdentifiers where

open import Data.Integer using (ℤ; +_; _-_)

compute-net-total : ℤ → ℤ → ℤ
compute-net-total gross-amount discount-amount =
  gross-amount - discount-amount

first-total : ℤ
first-total = compute-net-total (+ 100) (+ 15)

second-total : ℤ
second-total = compute-net-total (+ 40) (+ 0)
