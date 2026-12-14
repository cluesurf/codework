module StructuralEquality where

open import Data.Bool using (Bool; true; false; _∧_)
open import Data.List using (List; []; _∷_)
open import Data.Nat using (ℕ; _≡ᵇ_)
open import Data.String using (String; _==_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

data Node : Set where
  node : String → List ℕ → Node

_==List_ : List ℕ → List ℕ → Bool
[]       ==List []       = true
(x ∷ xs) ==List (y ∷ ys) = (x ≡ᵇ y) ∧ (xs ==List ys)
_        ==List _        = false

_==Node_ : Node → Node → Bool
node a xs ==Node node b ys = (a == b) ∧ (xs ==List ys)

sameStruct : node "a" (1 ∷ 2 ∷ []) ≡ node "a" (1 ∷ 2 ∷ [])
sameStruct = refl

equalCheck : Bool
equalCheck = node "a" (1 ∷ 2 ∷ []) ==Node node "a" (1 ∷ 2 ∷ [])

diffCheck : Bool
diffCheck = node "a" (1 ∷ 2 ∷ []) ==Node node "a" (1 ∷ 3 ∷ [])
