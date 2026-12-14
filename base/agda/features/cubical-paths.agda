{-# OPTIONS --cubical #-}
module CubicalPaths where

open import Cubical.Core.Primitives using (I; i0; i1; _≡_)

-- Function extensionality constructs a path directly by abstracting `i : I`.
funExt : ∀ {A B : Set} {f g : A → B} →
  ((x : A) → f x ≡ g x) → f ≡ g
funExt h i x = h x i

leftEndpoint : ∀ {A B : Set} {f g : A → B}
  (h : (x : A) → f x ≡ g x) → funExt h i0 ≡ f
leftEndpoint {f = f} _ _ = f

rightEndpoint : ∀ {A B : Set} {f g : A → B}
  (h : (x : A) → f x ≡ g x) → funExt h i1 ≡ g
rightEndpoint {g = g} _ _ = g
