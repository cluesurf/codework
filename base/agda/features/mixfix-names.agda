module MixfixNames where

open import Data.Nat using (ℕ)

data Flag : Set where
  true  : Flag
  false : Flag

infix 0 if_then_else_

if_then_else_ : ∀ {A : Set} → Flag → A → A → A
if true  then x else _ = x
if false then _ else y = y

chosen : ℕ
chosen = if true then 10 else 20

fallback : ℕ
fallback = if false then 10 else 20
