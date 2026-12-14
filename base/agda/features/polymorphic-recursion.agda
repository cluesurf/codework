module PolymorphicRecursion where

open import Data.Nat using (ℕ; zero; suc)
open import Data.Product using (_×_; _,_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

data Nest (A : Set) : Set where
  leaf   : A → Nest A
  branch : Nest (A × A) → Nest A

depth : ∀ {A : Set} → Nest A → ℕ
depth (leaf _)   = zero
depth (branch t) = suc (depth t)

leafDepth : depth (leaf 1) ≡ 0
leafDepth = refl

nestedDepth : depth (branch (branch (leaf ((1 , 2) , (3 , 4))))) ≡ 2
nestedDepth = refl
