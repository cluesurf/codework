{-# LANGUAGE BinaryLiterals #-}
module BitwiseOperators (maskA, maskB, bitwiseSummary) where

import Data.Bits ((.&.), (.|.), complement, xor)
import Data.Word (Word8)

maskA :: Word8
maskA = 0b1100

maskB :: Word8
maskB = 0b1010

bitwiseSummary :: (Word8, Word8, Word8, Word8)
bitwiseSummary =
  ( maskA .&. maskB,
    maskA .|. maskB,
    maskA `xor` maskB,
    complement maskA .&. 0b1111
  )

main :: IO ()
main = print bitwiseSummary
