module LiteralPatterns where

open import Data.Nat using (ℕ)
open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

httpLabel : ℕ → String
httpLabel 200 = "ok"
httpLabel 404 = "not_found"
httpLabel 500 = "server_error"
httpLabel _   = "other"

okSample : httpLabel 200 ≡ "ok"
okSample = refl

missingSample : httpLabel 404 ≡ "not_found"
missingSample = refl

otherSample : httpLabel 418 ≡ "other"
otherSample = refl
