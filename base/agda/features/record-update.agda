module RecordUpdate where

open import Data.Bool using (Bool; true)
open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Profile : Set where
  constructor mkProfile
  field
    name   : String
    role   : String
    active : Bool

original : Profile
original = mkProfile "Ada" "member" true

promoted : Profile
promoted = record original { role = "admin" }

checkPromotedRole : Profile.role promoted ≡ "admin"
checkPromotedRole = refl

checkOriginalRole : Profile.role original ≡ "member"
checkOriginalRole = refl
