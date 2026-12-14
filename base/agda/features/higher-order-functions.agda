module HigherOrderFunctions where

open import Data.Nat using (ℕ; _+_)

applyTwice : ∀ {A : Set} → (A → A) → A → A
applyTwice fn value = fn (fn value)

result : ℕ
result = applyTwice (λ x → x + 3) 4
