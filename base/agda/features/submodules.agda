module Submodules where

open import Data.Nat using (ℕ; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

module Math where
  square : ℕ → ℕ
  square x = x * x

  -- Nested test submodule stays separate from normal imports of `Math`.
  module Test where
    checkFive : square 5 ≡ 25
    checkFive = refl

open Math using (square)

twentyFive : ℕ
twentyFive = square 5

runTestCheck : square 5 ≡ 25
runTestCheck = Math.Test.checkFive
