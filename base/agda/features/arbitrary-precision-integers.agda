module ArbitraryPrecisionIntegers where

open import Data.Nat using (ℕ; zero; suc; _*_; _^_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

factorial : ℕ → ℕ
factorial zero    = 1
factorial (suc n) = suc n * factorial n

-- Agda compiles `ℕ` to arbitrary-precision GMP integers without 64-bit overflow.
twoPow100 : ℕ
twoPow100 = 2 ^ 100

fact30 : ℕ
fact30 = factorial 30

checkPow : twoPow100 ≡ 1267650600228229401496703205376
checkPow = refl

checkFact : fact30 ≡ 265252859812191058636308480000000
checkFact = refl
