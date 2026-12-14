module ImmutabilityDefault where

open import Data.Nat using (ℕ; _+_)

base : ℕ
base = 10

next : ℕ
next = base + 5
