module StringLiterals where

open import Data.Nat using (ℕ)
open import Data.String using (String; length)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

greeting : String
greeting = "Hello, \"world\"\n"

greetingLength : ℕ
greetingLength = length greeting

checkLength : greetingLength ≡ 15
checkLength = refl
