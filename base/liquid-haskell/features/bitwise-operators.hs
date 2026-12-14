{-# LANGUAGE BinaryLiterals #-}

module BitwiseOperators (maskA, maskB) where

import Data.Bits ((.&.), (.|.), complement, xor)

maskA :: Int
maskA = 0b1100

maskB :: Int
maskB = 0b1010

main :: IO ()
main = do
  print (maskA .&. maskB)
  print (maskA .|. maskB)
  print (maskA `xor` maskB)
  print (complement maskA .&. 0b1111)
