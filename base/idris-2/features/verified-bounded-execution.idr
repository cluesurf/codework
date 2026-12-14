module VerifiedBoundedExecution

import Data.Vect

%default total

Header : Type
Header = Vect 8 Bits8

scanHeader : Header -> Nat
scanHeader [] = 0
scanHeader (byte :: rest) =
  (if byte == 0xFF then 1 else 0) + scanHeader rest

sampleHeader : Header
sampleHeader = [0x45, 0x00, 0xFF, 0x10, 0x00, 0x40, 0xFF, 0x06]

flaggedCount : Nat
flaggedCount = scanHeader sampleHeader

-- An unbounded `while`-style loop fails `%default total` before code generation.
