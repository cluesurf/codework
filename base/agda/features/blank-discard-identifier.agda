module BlankDiscardIdentifier where

open import Data.Nat using (ℕ)
open import Data.Product using (_×_; _,_)
open import Data.String using (String)

secondValue : ∀ {A B : Set} → A × B → B
secondValue (_ , y) = y

numberResult : ℕ
numberResult = secondValue (10 , 42)

textResult : String
textResult = secondValue ("skip" , "keep")
