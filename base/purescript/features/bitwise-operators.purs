-- Uses purescript-integers (`Data.Int.Bits`) for bitwise operations.
module BitwiseOperators (maskA, maskB, bitAnd, bitOr, bitXor, bitNot4, main) where

import Prelude

import Data.Int.Bits (complement, (.&.), (.^.), (.|.))
import Effect (Effect)
import Effect.Console (logShow)

maskA :: Int
maskA = 0x0C -- binary 1100 (12)

maskB :: Int
maskB = 0x0A -- binary 1010 (10)

bitAnd :: Int
bitAnd = maskA .&. maskB

bitOr :: Int
bitOr = maskA .|. maskB

bitXor :: Int
bitXor = maskA .^. maskB

bitNot4 :: Int
bitNot4 = complement maskA .&. 0x0F

main :: Effect Unit
main = do
  logShow bitAnd
  logShow bitOr
  logShow bitXor
  logShow bitNot4
