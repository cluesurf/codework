module OpaqueAliases where

open import Data.List using (take)
open import Data.String using (String; toList; fromList)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

module Auth where
  opaque
    Token : Set
    Token = String

  opaque
    unfolding Token

    issueToken : String → Token
    issueToken raw = raw

    tokenPrefix : Token → String
    tokenPrefix t = fromList (take 3 (toList t))

open Auth using (Token; issueToken; tokenPrefix)

samplePrefix : String
samplePrefix = tokenPrefix (issueToken "abc123")
-- Outside `Auth`, `Token` does not unfold, so `tokenPrefix "abc123"` fails.

checkPrefix : samplePrefix ≡ "abc"
checkPrefix = refl
