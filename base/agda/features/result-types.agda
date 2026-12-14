module ResultTypes where

open import Data.Bool using (if_then_else_; _∧_)
open import Data.Maybe using (just; nothing)
open import Data.Nat using (ℕ; _≤ᵇ_)
open import Data.Nat.Show using (readMaybe)
open import Data.String using (String)
open import Data.Sum using (_⊎_; inj₁; inj₂)
open import Function using (case_of_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

-- `Data.Sum` (`_⊎_`) is Agda standard library's disjoint Result type.
pattern Err message = inj₁ message
pattern Ok  value   = inj₂ value

parsePort : String → String ⊎ ℕ
parsePort text = case readMaybe 10 text of λ where
  nothing  → Err "invalid port"
  (just n) → if (1 ≤ᵇ n) ∧ (n ≤ᵇ 65535) then Ok n else Err "out of range"

validPort : parsePort "8080" ≡ Ok 8080
validPort = refl

zeroPort : parsePort "0" ≡ Err "out of range"
zeroPort = refl

badPort : parsePort "abc" ≡ Err "invalid port"
badPort = refl
