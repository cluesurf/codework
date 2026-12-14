module LexicalScope where

open import Data.Nat using (ℕ; _+_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

base : ℕ
base = 10

addBase : ℕ → ℕ
addBase x = x + base

caller : ℕ
caller =
  let base = 100
  in addBase 5

checkLexical : caller ≡ 15
checkLexical = refl
