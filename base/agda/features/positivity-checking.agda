module PositivityChecking where

open import Data.List using (List; []; _∷_)

-- Strictly positive occurrence of `Tree` inside `List Tree` is accepted.
data Tree : Set where
  node : List Tree → Tree

leaf : Tree
leaf = node []

sampleTree : Tree
sampleTree = node (leaf ∷ leaf ∷ [])

-- Negative self-occurrence is rejected by Agda's strict positivity checker:
-- data Bad : Set where
--   wrap : (Bad → Bool) → Bad
