module ProceduralMacros where

open import Agda.Builtin.List using ([]; _∷_)
open import Agda.Builtin.Nat using (Nat)
open import Agda.Builtin.Reflection
open import Agda.Builtin.Unit using (⊤)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Point : Set where
  constructor mkPoint
  field x y : Nat

vArg : ∀ {A : Set} → A → Arg A
vArg = arg (arg-info visible (modality relevant quantity-ω))

macro
  makeGetter : Name → Term → TC ⊤
  makeGetter fieldName hole =
    unify hole (lam visible (abs "p" (def fieldName (vArg (var 0 []) ∷ []))))

getX : Point → Nat
getX = makeGetter Point.x
getY : Point → Nat
getY = makeGetter Point.y

checkY : getY (mkPoint 3 8) ≡ 8
checkY = refl
