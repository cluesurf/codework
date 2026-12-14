module ModuleFunctors where

open import Data.Nat using (ℕ; _+_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Step : Set where
  field
    delta : ℕ

module MakeCounter (S : Step) where
  open Step S

  increment : ℕ → ℕ
  increment n = n + delta

stepFive : Step
stepFive = record { delta = 5 }

module CounterByFive = MakeCounter stepFive

checkIncrement : CounterByFive.increment 10 ≡ 15
checkIncrement = refl
