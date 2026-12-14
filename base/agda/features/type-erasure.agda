{-# OPTIONS --erasure #-}
module TypeErasure where

open import Data.Bool using (Bool)
open import Data.Nat using (ℕ)
open import Data.String using (String; _==_)

-- The `@0` annotation erases the type parameter `A` completely at runtime.
record Box (@0 A : Set) : Set where
  constructor mkBox
  field
    unbox : A

intBox : Box ℕ
intBox = mkBox 1

strBox : Box String
strBox = mkBox "a"

runtimeContainerTag : ∀ {@0 A : Set} → Box A → String
runtimeContainerTag _ = "Box"

sameRuntimeBox : Bool
sameRuntimeBox = runtimeContainerTag intBox == runtimeContainerTag strBox
