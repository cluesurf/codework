module RadixLiterals where

open import Data.Nat using (ℕ; _+_; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- Agda natively parses decimal, binary (0b), and hexadecimal (0x) literals.
binaryVal : ℕ
binaryVal = 0b101010

hexVal : ℕ
hexVal = 0x2A

octalEquiv : ℕ
octalEquiv = 5 * 8 + 2

binEqDec : binaryVal ≡ 42
binEqDec = refl

hexEqDec : hexVal ≡ 42
hexEqDec = refl

allEqual : binaryVal ≡ hexVal
allEqual = refl
