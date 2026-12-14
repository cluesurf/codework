module FirstClassFunctions where

open import Data.List using (List; []; _∷_)
open import Data.Nat using (ℕ; _+_; _*_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

addOne : ℕ → ℕ
addOne x = x + 1

square : ℕ → ℕ
square x = x * x

applyAll : List (ℕ → ℕ) → ℕ → ℕ
applyAll []       x = x
applyAll (f ∷ fs) x = applyAll fs (f x)

pipeline : List (ℕ → ℕ)
pipeline = addOne ∷ square ∷ []

checkPipeline : applyAll pipeline 3 ≡ 16
checkPipeline = refl
