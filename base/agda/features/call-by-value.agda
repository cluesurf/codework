module CallByValue where

open import Data.Nat using (ℕ; _+_)
open import Data.Product using (_×_; _,_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

addTenLocally : ℕ → ℕ
addTenLocally amount =
  let amount = amount + 10
  in amount

price : ℕ
price = 50

outcome : ℕ × ℕ
outcome = addTenLocally price , price

checkOutcome : outcome ≡ (60 , 50)
checkOutcome = refl
