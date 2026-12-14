{-# OPTIONS --cubical #-}
module HigherInductiveTypes where

open import Cubical.Core.Primitives using (I; i0; i1; _≡_)
open import Data.Integer using (ℤ; +_)

-- Circle higher inductive type with point constructor `base` and path `loop`.
data S¹ : Set where
  base : S¹
  loop : base ≡ base

circleRec : ∀ {A : Set} (b : A) (l : b ≡ b) → S¹ → A
circleRec b _ base     = b
circleRec _ l (loop i) = l i

ap : ∀ {A B : Set} (f : A → B) {x y : A} → x ≡ y → f x ≡ f y
ap f p i = f (p i)

constantZero : S¹ → ℤ
constantZero = circleRec (+ 0) (λ _ → + 0)

atBase : constantZero base ≡ + 0
atBase _ = + 0

apLoop : ap constantZero loop ≡ (λ _ → + 0)
apLoop _ _ = + 0
