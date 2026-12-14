module Coeffects where

open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record ReadEnv : Set where
  constructor mkReadEnv
  field
    currentEnv : String

readConfig : ⦃ env : ReadEnv ⦄ → String
readConfig ⦃ env ⦄ = ReadEnv.currentEnv env

withEnv : ∀ {A : Set} → String → (⦃ ReadEnv ⦄ → A) → A
withEnv name action = action ⦃ mkReadEnv name ⦄

prodConfig : String
prodConfig = withEnv "prod" readConfig
-- Calling `readConfig` without a `ReadEnv` capability in context fails to typecheck.

checkProd : prodConfig ≡ "prod"
checkProd = refl
