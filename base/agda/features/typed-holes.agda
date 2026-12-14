module TypedHoles where

open import Data.Integer using (ℤ; +_; _+_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- Replacing `(f x)` with `{! !}` or `?` reports Goal `ℤ`
-- with local context `f : ℤ → ℤ` and `x : ℤ` in Agda's interactive mode.
applyTwice : (ℤ → ℤ) → ℤ → ℤ
applyTwice f x = f (f x)

addThree : ℤ → ℤ
addThree n = n + (+ 3)

checkTwice : applyTwice addThree (+ 4) ≡ + 10
checkTwice = refl
