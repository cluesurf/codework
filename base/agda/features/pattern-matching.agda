module PatternMatching where

open import Data.Bool using (if_then_else_)
open import Data.Nat using (ℕ; _≤ᵇ_)
open import Data.String using (String)

classifyScore : ℕ → String
classifyScore 100 = "perfect"
classifyScore n   =
  if 80 ≤ᵇ n then "strong"
  else if 60 ≤ᵇ n then "passing"
  else "retry"
