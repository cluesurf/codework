module BooleanValues where

open import Data.Bool using (Bool; true; false; not; _∧_; _∨_)
open import Data.Nat using (_<ᵇ_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

isReady : Bool
isReady = true

hasError : Bool
hasError = false

canProceed : Bool
canProceed = isReady ∧ not hasError

failedOrBlocked : Bool
failedOrBlocked = not isReady ∨ hasError

comparisonCheck : Bool
comparisonCheck = false ∨ (5 <ᵇ 3)

-- Passing `1 : ℕ` where `Bool` is expected is rejected at compile time.
checkProceed : canProceed ≡ true
checkProceed = refl

checkComparison : comparisonCheck ≡ false
checkComparison = refl
