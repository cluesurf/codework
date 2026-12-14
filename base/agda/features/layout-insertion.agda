module LayoutInsertion where

open import Data.Nat using (ℕ; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

rectArea : ℕ
rectArea =
  let width  = 4
      height = 5
  in width * height

rectAreaWhere : ℕ
rectAreaWhere = width * height
  where
    width : ℕ
    width = 4

    height : ℕ
    height = 5

checkArea : rectArea ≡ 20
checkArea = refl
