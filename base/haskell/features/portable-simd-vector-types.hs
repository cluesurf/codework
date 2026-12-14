{-# LANGUAGE MagicHash #-}
{-# LANGUAGE UnboxedTuples #-}
-- Compile with GHC SIMD codegen (-fllvm or GHC 9.12+ native SIMD backend).
module PortableSimdVectorTypes (addFloat4) where

import GHC.Exts (Float (..), packFloatX4#, plusFloatX4#, unpackFloatX4#)

addFloat4
  :: (Float, Float, Float, Float)
  -> (Float, Float, Float, Float)
  -> (Float, Float, Float, Float)
addFloat4 (F# a0, F# a1, F# a2, F# a3) (F# b0, F# b1, F# b2, F# b3) =
  case unpackFloatX4# (plusFloatX4# (packFloatX4# (# a0, a1, a2, a3 #)) (packFloatX4# (# b0, b1, b2, b3 #))) of
    (# r0, r1, r2, r3 #) -> (F# r0, F# r1, F# r2, F# r3)

main :: IO ()
main = print (addFloat4 (1, 2, 3, 4) (5, 6, 7, 8))
