{-# OPTIONS --guardedness #-}
module TracingCollection where

open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- Compiled Agda programs (GHC and JS backends) reclaim unreachable graphs
-- including cyclic codata automatically via tracing garbage collection.
data Chain : Set where
  end  : String → Chain
  link : String → Chain → Chain

record Cycle : Set where
  coinductive
  field
    label : String
    peer  : Cycle

tailValue : Chain → String
tailValue (end value)   = value
tailValue (link _ next) = tailValue next

reachableChain : Chain
reachableChain = link "head" (link "middle" (end "tail"))

checkTail : tailValue reachableChain ≡ "tail"
checkTail = refl
