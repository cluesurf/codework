module RecursiveBindings where

open import Data.Nat using (ℕ; zero; suc; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

computeFactorial : ℕ → ℕ
computeFactorial n = factorial n
  where
    factorial : ℕ → ℕ
    factorial zero    = 1
    factorial (suc k) = suc k * factorial k

factFive : computeFactorial 5 ≡ 120
factFive = refl

factZero : computeFactorial 0 ≡ 1
factZero = refl
