module ImmutableBindings where

open import Data.Nat using (ℕ; _+_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

port : ℕ
port = 8080

nextPort : ℕ
nextPort = port + 1

-- Reassigning `port = 9090` is rejected at compile time because
-- every Agda binding is immutable and may only be defined once.

checkNextPort : nextPort ≡ 8081
checkNextPort = refl
