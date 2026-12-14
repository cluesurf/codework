module NestedBlockComments where

open import Data.Nat using (ℕ)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

activeValue : ℕ
activeValue =
  {- Outer disabled calculation:
     {- Inner disabled draft: 100 + 200 -}
     legacyOffset = 99
  -}
  42

checkActive : activeValue ≡ 42
checkActive = refl
