module DependentPairs where

open import Data.Bool using (if_then_else_)
open import Data.Integer using (ℤ; +_; -_; _<ᵇ_)
open import Data.List using (List; []; _∷_)
open import Data.Nat using (ℕ; zero; suc)
open import Data.Product using (Σ; _,_)
import Data.Vec as Vec
open Vec using (Vec)

filterPos : List ℤ → Σ ℕ (λ n → Vec ℤ n)
filterPos []       = zero , Vec.[]
filterPos (x ∷ xs) =
  let (n , ys) = filterPos xs
  in if (+ 0 <ᵇ x) then (suc n , x Vec.∷ ys) else (n , ys)

positiveResult : Σ ℕ (λ n → Vec ℤ n)
positiveResult = filterPos (- (+ 1) ∷ + 4 ∷ + 0 ∷ + 7 ∷ [])

emptyResult : Σ ℕ (λ n → Vec ℤ n)
emptyResult = filterPos (- (+ 3) ∷ [])
