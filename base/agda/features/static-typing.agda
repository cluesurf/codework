module StaticTyping where

open import Data.Nat using (ℕ; _*_)

lineTotal : ℕ → ℕ → ℕ
lineTotal unitPrice quantity = unitPrice * quantity

total : ℕ
total = lineTotal 15 3
