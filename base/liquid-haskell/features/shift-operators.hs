module ShiftOperators (leftShifted, arithRight, logicalRight) where

import Data.Bits (shiftL, shiftR)
import Data.Int (Int32)
import Data.Word (Word32)

leftShifted :: Int32
leftShifted = shiftL 3 2

arithRight :: Int32
arithRight = shiftR (-16) 2

logicalRight :: Word32
logicalRight = shiftR (fromIntegral (-16 :: Int32) :: Word32) 2

main :: IO ()
main = do
  print leftShifted
  print arithRight
  print logicalRight
