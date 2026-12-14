{-# OPTIONS --safe #-}
module PureFunctions where

open import Data.Nat using (ℕ; _+_; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- Every Agda function without `IO` in its type is pure by construction.
squareSum : ℕ → ℕ → ℕ
squareSum a b = a * a + b * b

-- Calling `putStrLn` (`IO ⊤`) inside `squareSum` is rejected statically
-- because `IO ⊤` does not unify with `ℕ`.

checkSquareSum : squareSum 3 4 ≡ 25
checkSquareSum = refl
