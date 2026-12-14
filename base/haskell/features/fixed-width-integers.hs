module FixedWidthIntegers (small, port, counter) where

import Data.Int (Int64, Int8)
import Data.Word (Word16)
import Foreign.Storable (sizeOf)

small :: Int8
small = 127

port :: Word16
port = 65535

counter :: Int64
counter = 1000000000000

main :: IO ()
main = do
  print (small, sizeOf small)
  print (port, sizeOf port)
  print (counter, sizeOf counter)
