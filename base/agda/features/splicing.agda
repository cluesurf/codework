module Splicing where

open import Agda.Builtin.List using (List; []; _∷_)
open import Agda.Builtin.Nat using (Nat)
open import Agda.Builtin.Reflection
open import Agda.Builtin.Unit using (⊤)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

vArg : ∀ {A : Set} → A → Arg A
vArg = arg (arg-info visible (modality relevant quantity-ω))

spliceTerms : List Nat → Term → Term
spliceTerms []       tailTerm = tailTerm
spliceTerms (n ∷ ns) tailTerm =
  con (quote _∷_) (vArg (lit (nat n)) ∷ vArg (spliceTerms ns tailTerm) ∷ [])

macro
  spliceBetween : Nat → List Nat → Nat → Term → TC ⊤
  spliceBetween first middle last hole =
    let tailTerm = con (quote _∷_) (vArg (lit (nat last)) ∷ vArg (con (quote []) []) ∷ [])
        fullTerm = con (quote _∷_) (vArg (lit (nat first)) ∷ vArg (spliceTerms middle tailTerm) ∷ [])
    in unify hole fullTerm

spliced : spliceBetween 1 (2 ∷ 3 ∷ 4 ∷ []) 5 ≡ (1 ∷ 2 ∷ 3 ∷ 4 ∷ 5 ∷ [])
spliced = refl

splicedEmpty : spliceBetween 1 [] 5 ≡ (1 ∷ 5 ∷ [])
splicedEmpty = refl
