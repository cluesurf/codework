module Shadowing where

open import Data.Maybe using (fromMaybe)
open import Data.Nat using (ℕ; _*_)
open import Data.Nat.Show using (readMaybe)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

finalValue : ℕ
finalValue =
  let value = "42"
  in let value = fromMaybe 0 (readMaybe 10 value)
  in let value = value * 2
  in value

checkFinal : finalValue ≡ 84
checkFinal = refl
