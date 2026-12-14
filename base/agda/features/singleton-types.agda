module SingletonTypes where

open import Data.Bool using (Bool; true)
open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

readyTag : String
readyTag = "ready"

record Singleton {A : Set} (x : A) : Set where
  constructor mkSingleton
  field
    value : A
    proof : value ≡ x

acceptOnlyReady : Singleton readyTag → Bool
acceptOnlyReady _ = true

accepted : Bool
accepted = acceptOnlyReady (mkSingleton readyTag refl)
-- `mkSingleton "pending" refl` fails statically because `"pending" ≢ "ready"`.
