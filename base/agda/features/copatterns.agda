{-# OPTIONS --guardedness #-}
module Copatterns where

open import Data.Nat using (ℕ; suc)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Stream (A : Set) : Set where
  coinductive
  field
    head : A
    tail : Stream A

open Stream

natsFrom : ℕ → Stream ℕ
head (natsFrom n) = n
tail (natsFrom n) = natsFrom (suc n)

firstItem : head (natsFrom 5) ≡ 5
firstItem = refl

secondItem : head (tail (natsFrom 5)) ≡ 6
secondItem = refl
