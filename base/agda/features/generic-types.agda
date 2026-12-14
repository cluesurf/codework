module GenericTypes where

open import Data.List using (List; []; _∷_)
open import Data.Nat using (ℕ)
open import Data.String using (String)

firstOrDefault : ∀ {A : Set} → List A → A → A
firstOrDefault []       fallback = fallback
firstOrDefault (x ∷ _)  _        = x

firstNumber : ℕ
firstNumber = firstOrDefault (10 ∷ 20 ∷ []) 0

firstLabel : String
firstLabel = firstOrDefault [] "none"
