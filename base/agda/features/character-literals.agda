module CharacterLiterals where

open import Data.Char using (Char; toℕ)
open import Data.Nat using (ℕ)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

letter : Char
letter = 'A'

omega : Char
omega = 'Ω'

letterCode : ℕ
letterCode = toℕ letter

omegaCode : ℕ
omegaCode = toℕ omega

checkLetter : letterCode ≡ 65
checkLetter = refl

checkOmega : omegaCode ≡ 937
checkOmega = refl
