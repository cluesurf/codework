module TypeClasses where

open import Data.Bool using (Bool; true; false)
open import Data.Nat using (ℕ)
open import Data.Nat.Show using (show)
open import Data.String using (String; _++_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- Agda models type classes using `record` dictionaries and `instance` arguments.
record Printable (A : Set) : Set where
  field render : A → String

renderOf : ∀ {A : Set} ⦃ p : Printable A ⦄ → A → String
renderOf ⦃ p ⦄ = Printable.render p

instance
  natPrintable : Printable ℕ
  Printable.render natPrintable = show

  boolPrintable : Printable Bool
  Printable.render boolPrintable true  = "true"
  Printable.render boolPrintable false = "false"

formatPair : ∀ {A B : Set} ⦃ _ : Printable A ⦄ ⦃ _ : Printable B ⦄ → A → B → String
formatPair a b = renderOf a ++ ", " ++ renderOf b

checkPair : formatPair 7 true ≡ "7, true"
checkPair = refl
