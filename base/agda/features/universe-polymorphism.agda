module UniversePolymorphism where

open import Agda.Primitive using (Level)
open import Data.Nat using (ℕ)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

id : ∀ {ℓ : Level} {A : Set ℓ} → A → A
id x = x

atLevelZero : ℕ
atLevelZero = id 42

atLevelOne : Set
atLevelOne = id ℕ

checkZero : atLevelZero ≡ 42
checkZero = refl

checkOne : atLevelOne ≡ ℕ
checkOne = refl
