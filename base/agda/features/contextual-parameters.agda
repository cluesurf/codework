module ContextualParameters where

open import Data.Nat using (ℕ)
open import Data.Nat.Show using (show)
open import Data.String using (String; _++_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Serializer (A : Set) : Set where
  field
    serialize : A → String

instance
  natSerializer : Serializer ℕ
  Serializer.serialize natSerializer = show

  stringSerializer : Serializer String
  Serializer.serialize stringSerializer s = "\"" ++ s ++ "\""

encode : ∀ {A : Set} ⦃ s : Serializer A ⦄ → A → String
encode ⦃ s ⦄ value = Serializer.serialize s value

encodedNat : encode 42 ≡ "42"
encodedNat = refl

encodedStr : encode "ok" ≡ "\"ok\""
encodedStr = refl
