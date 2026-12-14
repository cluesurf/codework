module HigherKindedParameters where

open import Data.Maybe using (Maybe; just; nothing)
open import Data.Nat using (ℕ; _+_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Functor (F : Set → Set) : Set₁ where
  field
    fmap : ∀ {A B : Set} → (A → B) → F A → F B

maybeFunctor : Functor Maybe
Functor.fmap maybeFunctor _ nothing  = nothing
Functor.fmap maybeFunctor f (just x) = just (f x)

incremented : Maybe ℕ
incremented = Functor.fmap maybeFunctor (λ x → x + 1) (just 4)

checkIncremented : incremented ≡ just 5
checkIncremented = refl
