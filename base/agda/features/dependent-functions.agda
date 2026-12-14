module DependentFunctions where

data ℕ : Set where
  zero : ℕ
  suc  : ℕ → ℕ

data Vec (A : Set) : ℕ → Set where
  []  : Vec A zero
  _∷_ : ∀ {n} → A → Vec A n → Vec A (suc n)

infixr 5 _∷_

head : ∀ {A : Set} {n : ℕ} → Vec A (suc n) → A
head (x ∷ _) = x

sample : Vec ℕ (suc (suc zero))
sample = suc zero ∷ zero ∷ []

firstElement : ℕ
firstElement = head sample
