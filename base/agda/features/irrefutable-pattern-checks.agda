module IrrefutablePatternChecks where

open import Data.Maybe using (Maybe; just; nothing)
open import Data.Nat using (ℕ; _+_)
open import Data.Product using (_×_; _,_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- Single-constructor patterns like `_×_` are irrefutable and valid in `let`.
sumPair : ℕ × ℕ → ℕ
sumPair pair =
  let (x , y) = pair
  in x + y

-- Refutable patterns like `let just v = opt in v` are rejected in `let`;
-- `Maybe` requires exhaustive pattern matching on both `just` and `nothing`.
unwrapOrZero : Maybe ℕ → ℕ
unwrapOrZero (just v) = v
unwrapOrZero nothing  = 0

checkSum : sumPair (2 , 5) ≡ 7
checkSum = refl
