{-# OPTIONS --prop #-}
module ProofIrrelevance where

data _≡ₚ_ {P : Prop} (x : P) : P → Set where
  reflₚ : x ≡ₚ x

data _≡ₛ_ {A : Set} (x : A) : A → Set where
  reflₛ : x ≡ₛ x

-- Any two proofs of the same `Prop` are definitionally equal by conversion.
irrel : ∀ {P : Prop} (p₁ p₂ : P) → p₁ ≡ₚ p₂
irrel p₁ p₂ = reflₚ

respIrrel : ∀ {P : Prop} {A : Set} (f : P → A) (p₁ p₂ : P) → f p₁ ≡ₛ f p₂
respIrrel f p₁ p₂ = reflₛ
