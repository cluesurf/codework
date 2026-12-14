module ExtensibleLiteralsThroughTraits where

open import Agda.Builtin.FromString using (IsString; fromString)
open import Data.String using (String)
open import Data.Unit using (⊤)

record Email : Set where
  constructor mkEmail
  field
    raw : String

instance
  emailIsString : IsString Email
  IsString.Constraint emailIsString _ = ⊤
  IsString.fromString emailIsString s = mkEmail s

contact : Email
contact = "ada@example.org"

contactRaw : String
contactRaw = Email.raw contact
