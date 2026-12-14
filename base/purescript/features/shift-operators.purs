-- Uses purescript-integers (`Data.Int.Bits`) for signed and logical shifts.
module ShiftOperators (leftShift, arithRightShift, logicalRightShift, main) where

import Prelude

import Data.Int.Bits (shl, shr, zshr)
import Effect (Effect)
import Effect.Console (logShow)

leftShift :: Int
leftShift = shl 3 2

arithRightShift :: Int
arithRightShift = shr (-16) 2

logicalRightShift :: Int
logicalRightShift = zshr (-16) 2

main :: Effect Unit
main = do
  logShow leftShift
  logShow arithRightShift
  logShow logicalRightShift
