module CompileTimeReflection where

open import Agda.Builtin.List using (List; []; _∷_)
open import Agda.Builtin.Nat using (Nat)
open import Agda.Builtin.Reflection
open import Agda.Builtin.String using (String)
open import Agda.Builtin.Unit using (⊤)

record User : Set where
  field id : Nat
        name : String

vArg : ∀ {A : Set} → A → Arg A
vArg = arg (arg-info visible (modality relevant quantity-ω))
quoteStrings : List String → Term
quoteStrings []       = con (quote []) []
quoteStrings (s ∷ ss) = con (quote _∷_) (vArg (lit (string s)) ∷ vArg (quoteStrings ss) ∷ [])
extractNames : List (Arg Name) → List String
extractNames []             = []
extractNames (arg _ n ∷ ns) = primShowQName n ∷ extractNames ns
macro
  fieldNames : Name → Term → TC ⊤
  fieldNames typeName hole = bindTC (getDefinition typeName) λ where
    (record-type _ fields) → unify hole (quoteStrings (extractNames fields))
    _                      → unify hole (quoteStrings [])

userFieldNames : List String
userFieldNames = fieldNames User
