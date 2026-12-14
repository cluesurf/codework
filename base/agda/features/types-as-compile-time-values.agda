module TypesAsCompileTimeValues where

open import Data.Bool using (Bool; true; false)
open import Data.Nat using (ℕ; _+_)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record Pair (T : Set) : Set where
  constructor mkPair
  field
    first  : T
    second : T

-- Types are ordinary first-class compile-time values of type `Set`.
PairOf : Set → Set
PairOf T = Pair T

natPair : PairOf ℕ
natPair = mkPair 4 9

boolPair : PairOf Bool
boolPair = mkPair true false

checkSum : Pair.first natPair + Pair.second natPair ≡ 13
checkSum = refl

checkBool : Pair.first boolPair ≡ true
checkBool = refl
