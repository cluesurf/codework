module FixedWidthIntegers where

open import Data.Nat using (ℕ)
open import Data.Word64 using (Word64; fromℕ)
open import Relation.Binary.PropositionalEquality using (_≡_; refl)

record FixedInt (bytes : ℕ) : Set where
  constructor mkFixed
  field raw : Word64

byteSize : ∀ {bytes : ℕ} → FixedInt bytes → ℕ
byteSize {bytes} _ = bytes

small : FixedInt 1
small = mkFixed (fromℕ 127)
port : FixedInt 2
port = mkFixed (fromℕ 65535)
counter : FixedInt 8
counter = mkFixed (fromℕ 1_000_000_000_000)

checkInt8 : byteSize small ≡ 1
checkInt8 = refl
checkUInt16 : byteSize port ≡ 2
checkUInt16 = refl
checkInt64 : byteSize counter ≡ 8
checkInt64 = refl
