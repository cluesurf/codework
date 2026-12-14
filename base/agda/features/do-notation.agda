module DoNotation where

open import Data.Maybe using (Maybe; just; nothing; _>>=_)
open import Data.Nat using (ℕ; _+_)
open import Data.Nat.Show using (readMaybe)
open import Data.String using (String)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

parseNat : String → Maybe ℕ
parseNat = readMaybe 10

addParsed : String → String → Maybe ℕ
addParsed first second = do
  x ← parseNat first
  y ← parseNat second
  just (x + y)

validSum : addParsed "12" "30" ≡ just 42
validSum = refl

invalidSum : addParsed "12" "bad" ≡ nothing
invalidSum = refl
