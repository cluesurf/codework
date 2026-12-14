module WithAbstraction where

open import Data.Bool using (Bool; true; false; if_then_else_)
open import Data.List using (List; []; _∷_)
open import Data.Nat using (ℕ; zero; suc; _≤_; z≤n; s≤s)

filterList : ∀ {A : Set} → (A → Bool) → List A → List A
filterList p []       = []
filterList p (x ∷ xs) = if p x then x ∷ filterList p xs else filterList p xs

listLength : ∀ {A : Set} → List A → ℕ
listLength []       = zero
listLength (_ ∷ xs) = suc (listLength xs)

step≤ : ∀ {m n} → m ≤ n → m ≤ suc n
step≤ z≤n     = z≤n
step≤ (s≤s p) = s≤s (step≤ p)

filterProof : ∀ {A : Set} (p : A → Bool) (xs : List A) →
  listLength (filterList p xs) ≤ listLength xs
filterProof p []       = z≤n
filterProof p (x ∷ xs) with p x
filterProof p (x ∷ xs) | true  = s≤s (filterProof p xs)
filterProof p (x ∷ xs) | false = step≤ (filterProof p xs)
