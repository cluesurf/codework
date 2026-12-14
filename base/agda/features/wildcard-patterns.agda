module WildcardPatterns where

open import Data.Nat using (ℕ)
open import Data.Product using (_×_; _,_)
open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

middle : ∀ {A B C : Set} → A × B × C → B
middle (_ , y , _) = y

numberMid : middle (1 , 42 , 9) ≡ 42
numberMid = refl

stringMid : middle ("a" , "b" , "c") ≡ "b"
stringMid = refl
