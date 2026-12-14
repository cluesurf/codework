{-# LANGUAGE BinaryLiterals #-}
{-# LANGUAGE DataKinds #-}
module BitwiseOperators where

import Clash.Prelude

maskA, maskB :: Unsigned 4
maskA = 0b1100
maskB = 0b1010

bitwiseResults :: (Unsigned 4, Unsigned 4, Unsigned 4, Unsigned 4)
bitwiseResults =
  ( maskA .&. maskB   -- 0b1000 (8)
  , maskA .|. maskB   -- 0b1110 (14)
  , maskA `xor` maskB -- 0b0110 (6)
  , complement maskA  -- 0b0011 (3)
  )
