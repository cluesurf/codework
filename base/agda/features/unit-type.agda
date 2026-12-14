module UnitType where

open import Data.Bool using (Bool; true)
open import Data.Unit using (⊤; tt)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

recordPing : ⊤
recordPing = tt

done : ⊤
done = recordPing

unitEqual : done ≡ tt
unitEqual = refl

verifyUnit : Bool
verifyUnit = true
