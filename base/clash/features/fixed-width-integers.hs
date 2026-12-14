{-# LANGUAGE DataKinds #-}
module FixedWidthIntegers where

import Clash.Prelude
import Data.Bits (finiteBitSize)

small :: Signed 8
small = 127

port :: Unsigned 16
port = 65535

counter :: Signed 64
counter = 1000000000000

byteSizes :: (Int, Int, Int)
byteSizes =
  ( finiteBitSize small `div` 8
  , finiteBitSize port `div` 8
  , finiteBitSize counter `div` 8
  )
