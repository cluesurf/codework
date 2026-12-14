module BidirectionalChecking where

open import Data.Nat using (ℕ; _+_; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

applyToTen : (ℕ → ℕ) → ℕ
applyToTen f = f 10

-- Bidirectional checking pushes `ℕ` into the unannotated lambda parameter `x`
-- and synthesizes `ℕ` for the resulting expression.
plusOneResult : ℕ
plusOneResult = applyToTen (λ x → x + 1)

doubledResult : ℕ
doubledResult = applyToTen (λ x → x * 2)

checkPlusOne : plusOneResult ≡ 11
checkPlusOne = refl

checkDoubled : doubledResult ≡ 20
checkDoubled = refl
