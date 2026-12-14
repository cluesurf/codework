module Tuples where

open import Data.Nat using (ℕ)
open import Data.Product using (_×_; _,_; proj₁; proj₂)
open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

entry : String × ℕ
entry = "Ada" , 1843

first : String
first = proj₁ entry

second : ℕ
second = proj₂ entry

checkFirst : first ≡ "Ada"
checkFirst = refl

checkSecond : second ≡ 1843
checkSecond = refl
