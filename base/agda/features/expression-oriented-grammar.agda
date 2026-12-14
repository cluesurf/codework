module ExpressionOrientedGrammar where

open import Data.Bool using (Bool; true; false; if_then_else_)
open import Data.Nat using (ℕ; zero; suc)
open import Data.String using (String)

isEven : ℕ → Bool
isEven zero          = true
isEven (suc zero)    = false
isEven (suc (suc n)) = isEven n

parity : ℕ → String
parity n =
  let label = if isEven n then "even" else "odd"
  in label

evenSample : String
evenSample = parity 4

oddSample : String
oddSample = parity 7
