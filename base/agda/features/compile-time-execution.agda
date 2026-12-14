module CompileTimeExecution where

open import Data.Nat using (ℕ; zero; suc; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

factorial : ℕ → ℕ
factorial zero    = 1
factorial (suc n) = suc n * factorial n

fact6 : ℕ
fact6 = factorial 6

-- Agda reduces `factorial 6` completely during typechecking to verify `refl`.
fact6Is720 : fact6 ≡ 720
fact6Is720 = refl
