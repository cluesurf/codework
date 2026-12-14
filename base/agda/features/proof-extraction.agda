{-# OPTIONS --prop #-}
module ProofExtraction where

open import Data.Nat using (ℕ; zero; suc)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

data ⊥ₚ : Prop where
record ⊤ₚ : Prop where
  constructor ttₚ

_≤ₚ_ : ℕ → ℕ → Prop
zero  ≤ₚ _     = ⊤ₚ
suc _ ≤ₚ zero  = ⊥ₚ
suc a ≤ₚ suc b = a ≤ₚ b

maxNat : ℕ → ℕ → ℕ
maxNat zero    b       = b
maxNat (suc a) zero    = suc a
maxNat (suc a) (suc b) = suc (maxNat a b)

-- Proof terms in `Prop` are checked by the kernel and erased by `agda --compile`.
maxGeLeft : ∀ a b → a ≤ₚ maxNat a b
maxGeLeft zero    _       = ttₚ
maxGeLeft (suc a) zero    = maxGeLeft a zero
maxGeLeft (suc a) (suc b) = maxGeLeft a b

extractedResult : maxNat 3 8 ≡ 8
extractedResult = refl
