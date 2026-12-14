module FunctionComposition where

open import Data.Nat using (ℕ; _+_; _*_)
open import Function using (_∘_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

increment : ℕ → ℕ
increment x = x + 1

square : ℕ → ℕ
square x = x * x

incrementThenSquare : ℕ → ℕ
incrementThenSquare = square ∘ increment

checkComposed : incrementThenSquare 4 ≡ 25
checkComposed = refl
