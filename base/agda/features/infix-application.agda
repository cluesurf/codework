module InfixApplication where

open import Data.Bool using (Bool)
open import Data.Nat using (ℕ)
open import Data.Nat.Divisibility using (_∣?_)
open import Relation.Nullary.Decidable using (does)

infix 4 _divides_

_divides_ : ℕ → ℕ → Bool
a divides b = does (a ∣? b)

dividesTwelve : Bool
dividesTwelve = 3 divides 12

doesNotDivide : Bool
doesNotDivide = 5 divides 12
